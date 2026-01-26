From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/servarr: Harden systemd services for sonarr and radarr
Date: Mon, 26 Jan 2026 21:33:47 +0000
Message-ID: <483483.rc2729340442@nixpkgs.nixlore.dev>
In-Reply-To: <483483.patch.e23c69f95397@nixpkgs.nixlore.dev>
References: <483483@nixpkgs.nixlore.dev> <483483.patch.e23c69f95397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483483#discussion_r2729340442
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/servarr/radarr.nix b/nixos/modules/services/misc/servarr/radarr.nix
> @@ -64,6 +64,40 @@ in
>          EnvironmentFile = cfg.environmentFiles;
>          ExecStart = "${cfg.package}/bin/Radarr -nobrowser -data='${cfg.dataDir}'";
>          Restart = "on-failure";
> +
> +        # Hardening
> +        CapabilityBoundingSet = "";
> +        NoNewPrivileges = true;
> +        ProtectSystem = "strict";

```suggestion
```
