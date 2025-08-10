From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add WorkingDirectory
Date: Sun, 10 Aug 2025 11:16:17 +0000
Message-ID: <432214.rc2265235885@nixpkgs.nixlore.dev>
In-Reply-To: <432214.patch.f26c52e8cf78@nixpkgs.nixlore.dev>
References: <432214@nixpkgs.nixlore.dev> <432214.patch.f26c52e8cf78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432214#discussion_r2265235885
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -95,6 +95,14 @@ in
>        '';
>      };
>  
> +    workDir = mkOption {
> +      default = cfg.dataDir;

having an option's default value depend on another config option breaks building the manual (see the pr check here: https://github.com/NixOS/nixpkgs/actions/runs/16860566362/job/47760127600?pr=432214). please add `defaultText = lib.literalExpression "config.services.traefik.dataDir";` here to fix the manual.
