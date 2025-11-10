From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use externalPath
Date: Mon, 10 Nov 2025 05:58:43 +0000
Message-ID: <460102.rc2508855805@nixpkgs.nixlore.dev>
In-Reply-To: <460102.patch.5949a1887154@nixpkgs.nixlore.dev>
References: <460102@nixpkgs.nixlore.dev> <460102.patch.5949a1887154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460102#discussion_r2508855805
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -33,25 +33,15 @@ in
> [...]
>      databasePasswordFile = lib.mkOption {
> -      type = lib.types.nullOr (
> -        lib.types.pathWith {
> -          inStore = false;
> -          absolute = true;
> -        }
> -      );
> +      type = lib.types.nullOr (lib.types.externalPath);

Nit: unnecessary parens here
