From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Tue, 24 Mar 2026 01:21:16 +0000
Message-ID: <497946.rc2978475497@nixpkgs.nixlore.dev>
In-Reply-To: <497946.rc2978259790@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev> <497946.rc2978259790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#discussion_r2978475497
X-GitHub-Login: nadja-y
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

I understand this tooling is important for Lean users — it's something I want to provide as well. But writing project configuration files from a shellHook is application-level integration that doesn't fit the scope of a nixpkgs builder. The planned community overlay will handle this.
