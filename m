From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/servarr: Harden systemd services for sonarr and radarr
Date: Mon, 26 Jan 2026 21:33:59 +0000
Message-ID: <483483.rc2729341025@nixpkgs.nixlore.dev>
In-Reply-To: <483483.patch.0e6ec4bc378b@nixpkgs.nixlore.dev>
References: <483483@nixpkgs.nixlore.dev> <483483.patch.0e6ec4bc378b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483483#discussion_r2729341025
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/servarr/sonarr.nix b/nixos/modules/services/misc/servarr/sonarr.nix
> @@ -69,6 +69,40 @@ in
>            "-data=${cfg.dataDir}"
>          ];
>          Restart = "on-failure";
> +
> +        # Hardening
> +        CapabilityBoundingSet = "";
> +        NoNewPrivileges = true;
> +        ProtectSystem = "strict";

```suggestion
```
