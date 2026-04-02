From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Thu, 02 Apr 2026 01:18:56 +0000
Message-ID: <502388.rc3025404153@nixpkgs.nixlore.dev>
In-Reply-To: <502388.patch.a580213d749c@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.patch.a580213d749c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3025404153
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,308 @@
> [...]
> +          ProtectKernelLogs = true;
> +          ProtectControlGroups = true;
> +          NoNewPrivileges = true;
> +          LockPersonality = true;
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +          SystemCallArchitectures = "native";
> +

It looks like this runs as root? Probably good to user DynamicUser and PrivateUsers:

```
DynamicUser = true;
PrivateUsers = true;
```

Some other hardening bits which may be warranted:
```
ProcSubset = "pid";
ProtectClock = true;
ProtectHostname = true;
ProtectKernelModules = true;
ProtectKernelTunables = true;
ProtectProc = "invisible";
RestrictNamespaces = true;
UMask = "0077";
```

As an additional hardening option, you could start with a TemporaryFileSystem and allowlist specific paths on top of it. Note that some other options ([like `ProtectSystem = "strict"`](https://github.com/systemd/systemd/issues/18999)) wind up negating some of the benefits since that option read-only mounts on top of the empty root.

```
PrivateUsers = true;
DynamicUser = true;

TemporaryFileSystem = "/";
BindPaths = [
  "/dev/ttyUSB0"
  "/var/lib/private/thread" # The underlying StateDirectory path
];
BindReadOnlyPaths = [
  "/nix/store"
];
```

Alternately, you could take a look at a similar service, like [zigbee2mqtt](https://github.com/NixOS/nixpkgs/blob/60bc5ae3cb14d7572844033f7fa13c88f19912c6/nixos/modules/services/home-automation/zigbee2mqtt.nix#L92-L133) and see which options you could take from there.
