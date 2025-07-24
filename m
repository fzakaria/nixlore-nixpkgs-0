From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Thu, 24 Jul 2025 15:01:40 +0000
Message-ID: <427528.rc2228785841@nixpkgs.nixlore.dev>
In-Reply-To: <427528.rc2228414488@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.rc2228414488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2228785841
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -123,30 +106,93 @@ let
> [...]
> +          builtins.storeDir
> +          "/etc/"
> +        ] ++ lib.optional (cfg.secretsFile != null) cfg.secretsFile;
> +        DeviceAllow = "/dev/rfkill rw";
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;

[`systemd.exec(5)`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html) about `PrivateDevices`:

> Takes a boolean argument. If true, sets up a new /dev/ mount for the executed processes and only adds API pseudo devices such as /dev/null, /dev/zero or /dev/random (as well as the pseudo TTY subsystem) to it, but no physical devices such as /dev/sda, system memory /dev/mem, system ports /dev/port and others. This is useful to turn off physical device access by the executed process.
>
> Enabling this option will install a system call filter to block low-level I/O system calls that are grouped in the @raw-io set, remove CAP_MKNOD and CAP_SYS_RAWIO from the capability bounding set for the unit […]

This means that `/dev/rfkill` will not exist in the private `/dev` and cannot be created by the service itself (looking through the source code, I don’t think wpa_supplicant tries to create device nodes).

The default `DevicePolicy` will filter access to only allowed devices via eBPF, due at least one `DeviceAllow` directive being present, and the specific `DeviceAllow` directive will permit access to `/dev/rfkill`. But it does not create the device node on its own. Citing from [`systemd.resource-control(5)`](https://www.freedesktop.org/software/systemd/man/latest/systemd.resource-control.html):

> Control access to specific device nodes by the executed processes. Takes two space-separated strings: a device node specifier followed by a combination of r, w, m to control reading, writing, or creation of the specific device nodes by the unit (mknod), respectively. This functionality is implemented using eBPF filtering.
>
> When access to all physical devices should be disallowed, PrivateDevices= may be used instead. See [systemd.exec(5)](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html).

If you check the systemd source code, you will also see that in https://github.com/systemd/systemd/blob/603916702dabb55f7f9553af7cb6adf49b707dee/src/core/namespace.c#L1299 it will only clone a closed set of device nodes (through calls to `clone_device_node()`).

In <https://github.com/systemd/systemd/blob/603916702dabb55f7f9553af7cb6adf49b707dee/src/core/cgroup.c>, where the `DeviceAllow` set is processed, no device nodes are created.

As far as I can see this means that the `DeviceAllow` directive will be ineffective in combination with `PrivateDevices` unless the device node is explicitly created.
