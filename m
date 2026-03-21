From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Sat, 21 Mar 2026 20:33:19 +0000
Message-ID: <497946.rc2970185643@nixpkgs.nixlore.dev>
In-Reply-To: <497946.patch.e8db3457165a@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev> <497946.patch.e8db3457165a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#discussion_r2970185643
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/lake/default.nix b/pkgs/build-support/lake/default.nix
> @@ -0,0 +1,324 @@
> [...]
> +        lakePackageName = leanPackageName;
> +        # Canonicalize overrideLakeDepsAttrs as an attribute overlay,
> +        # following the same pattern as buildGoModule's overrideModAttrs.
> +        overrideLakeDepsAttrs = lib.toExtension overrideLakeDepsAttrs;
> +      };
> +
> +      meta = meta // {
> +        platforms = meta.platforms or lean4.meta.platforms or lib.platforms.all;

In which situations `lean4.meta.platforms` can fail?
