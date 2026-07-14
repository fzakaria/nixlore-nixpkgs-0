From: "shellhazard" <shellhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rmfakecloud: add dataDir option
Date: Tue, 14 Jul 2026 23:14:57 +0000
Message-ID: <496769.rc3583262372@nixpkgs.nixlore.dev>
In-Reply-To: <496769.rc2909874004@nixpkgs.nixlore.dev>
References: <496769@nixpkgs.nixlore.dev> <496769.rc2909874004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496769#discussion_r3583262372
X-GitHub-Login: shellhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -76,72 +88,88 @@ in
> [...]
> +
> +      tmpfiles.settings."10-rmfakecloud".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
> +        user = "root";
> +        group = "root";
> +        mode = "0700";
> +      };
> +
> +      mounts = lib.optional isCustomDataDir {

Alright, I ran some tests with this, disabling the mount and setting the following under `serviceConfig`:
```
BindPaths = lib.mkIf isCustomDataDir [
  "${cfg.dataDir}:/var/lib/private/rmfakecloud"
];
```
Permission denied on the pre-existing directory and won't start at all on a fresh path:
```
rmfakecloud-start[1165045]: time="2026-07-14T23:38:21+01:00" level=fatal msg="cannot create the user path /var/lib/rmfakecloud/users"
```

...but after switching back to using the mount I started getting permission errors. And after a full reboot, it's now owned by root again and won't start. I guess the only reason this was working initially is because the directory already existed. I'm beginning to wonder if it's even possible to make a custom `dataDir` option work without caveats while `DynamicUser` is enabled.

Is there something obvious I'm missing with the way bind paths are meant to be used? If not, I'll likely just close this PR.
