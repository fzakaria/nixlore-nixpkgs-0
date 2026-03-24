From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Tue, 24 Mar 2026 10:08:32 +0000
Message-ID: <497946.rc2980420998@nixpkgs.nixlore.dev>
In-Reply-To: <497946.rc2978259790@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev> <497946.rc2978259790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#discussion_r2980420998
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/lake/default.nix b/pkgs/build-support/lake/default.nix
> @@ -0,0 +1,326 @@
> [...]
> +        );
> +
> +      passthru = passthru // {
> +        inherit computedLakeDeps lean4 allLeanDeps;
> +        lakePackageName = leanPackageName;
> +        # Canonicalize overrideLakeDepsAttrs as an attribute overlay,
> +        # following the same pattern as buildGoModule's overrideModAttrs.
> +        overrideLakeDepsAttrs = lib.toExtension overrideLakeDepsAttrs;

This is a fair point! The community overlay is the way to go here.
