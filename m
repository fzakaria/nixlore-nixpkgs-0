From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: wait for all device nodes to be present
Date: Sun, 16 Nov 2025 13:52:17 +0000
Message-ID: <452645.rc2531971360@nixpkgs.nixlore.dev>
In-Reply-To: <452645.rc2490758677@nixpkgs.nixlore.dev>
References: <452645@nixpkgs.nixlore.dev> <452645.rc2490758677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452645#discussion_r2531971360
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -289,11 +293,52 @@
> [...]
> +          (lib.mkIf config.virtualisation.podman.enable [ "podman.service" ])
> +        ];
>          wantedBy = [ "multi-user.target" ];
> -        after = [ "systemd-udev-settle.service" ];
>          serviceConfig = {
>            RuntimeDirectory = "cdi";
>            RemainAfterExit = true;
> +          ExecStartPre = pkgs.writeShellScript "wait-for-nvidia-devices" ''

I see... I'd have suggested to use systemd generators, but I just don't trust this lot of C, and I honestly don't understand this part of the manual:

> Generators are run very early at boot and cannot rely on any external services. They may not talk to any other process. That includes simple things such as logging to [syslog(3)](https://man7.org/linux/man-pages/man3/syslog.3.html), or systemd itself (this means: no [systemctl(1)](https://www.freedesktop.org/software/systemd/man/latest/systemctl.html#))! Non-essential file systems like /var/ and /home/ are mounted after generators have run. Generators can however rely on the most basic kernel functionality to be available, as well as mounted /sys/, /proc/, /dev/, /usr/ and /run/ file systems.
