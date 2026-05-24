From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sun, 24 May 2026 19:49:06 +0000
Message-ID: <509610.rc3295212465@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3295212465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
> @@ -0,0 +1,198 @@
> [...]
> +          static_monitors = lib.mkOption {
> +            type = lib.types.nullOr lib.types.str;
> +            default = null;
> +            description = "the directory in which static monitor definitions reside. set per default to static monitor directory generated from services.autokuma.staticMonitors, can be set to a custom directory with files placed manually";
> +          };
> +
> +          docker = {
> +            enabled = lib.mkEnableOption "reading monitor configuration from docker labels; will add autokuma user to docker / podman group which would allow it to gain root, use services.uptime-kuma.docker.addGroups = false; to disable";

```suggestion
            enabled = lib.mkEnableOption "reading monitor configuration from OCI container labels. This will add the autokuma user to docker/podman group which could allow it to gain root, set `services.uptime-kuma.docker.addGroups = false` to disable";
```
