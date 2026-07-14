From: "shellhazard" <shellhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rmfakecloud: add dataDir option
Date: Tue, 14 Jul 2026 21:25:54 +0000
Message-ID: <496769.rc3582730875@nixpkgs.nixlore.dev>
In-Reply-To: <496769.rc2909886880@nixpkgs.nixlore.dev>
References: <496769@nixpkgs.nixlore.dev> <496769.rc2909886880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496769#discussion_r3582730875
X-GitHub-Login: shellhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -76,72 +88,88 @@ in
> [...]
> +          WorkingDirectory = serviceDataDir;
> +          StateDirectory = baseNameOf serviceDataDir;
> +          UMask = "0027";
> +        };
> +      };
> +
> +      tmpfiles.settings."10-rmfakecloud".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
> +        user = "root";

Honest answer: I am not sure, and I don't know. The service has been running on my box since I opened the PR, and the path I'm using at `/opt/rmfakecloud` looks like this:
```
drwxr-xr-x 1 nobody nogroup  10 Mar  5 03:22 rmfakecloud
```
