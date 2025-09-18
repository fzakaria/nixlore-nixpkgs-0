From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Thu, 18 Sep 2025 20:06:32 +0000
Message-ID: <437723.rc2361011957@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.f5deefd4631e@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.f5deefd4631e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2361011957
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -311,6 +357,8 @@ in
>      warnings = optionals config.warnUndeclaredOptions (
>        mapAttrsToList (k: v: "undeclared Nixpkgs option set: config.${k}") config._undeclared or { }
>      );
> +
> +    allowlistedLicenses = lib.mkIf config.cudaSupport cudaLicenses;

Sorry, I think we should never implicitly override or auto-complete user's consent choices, with the obvious exception of the "free" software licenses. In fact, I'm convinced that `allow*` configuration options are the perfect example of where we absolutely do need dynamic scopes: it should only be possible to set these options once at the top-level, and never from the imported code. Importantly, if we ever call `nixpkgsFun` with extended `allow*` definitions, we're no longer able to prove that `pkgs` does not depend on any of `pkgs{Unfree,Insecure,Broken}`.

"Implicitly overriding user's consents" is what an expression `pkgs.pkgsCuda.blender` would do with this change.

By introducing `pkgsForCudaArch` https://github.com/NixOS/nixpkgs/pull/406568, you implicitly started implementing the "Builder" pattern for `pkgs/top-level/config`. Following this logic, and ignoring the scoping concerns, you could introduce an explicit `allowUnfree` (`allowNvidia`) step into the path: https://github.com/NixOS/nixpkgs/pull/435082. Instead of polluting the top-level scope, we could introduce a dedicated entry point: `pkgs.CONFIGURE.allowUnfree.TRUE.allowLicense.APPEND.nvidiaCudaRedist.cudaSupport.TRUE.allowInsecurePnames.EMPTY.RESULT.blender`.

That said, I'd like to reiterate again, implementing a "`config` Builder" on the Nixpkgs side does not really solve the Flakes UX problem. For example, for the snippet above you'd have to not only obtain `attrNames lib.licenses`, but also obtain a "superset of all pnames in Nixpkgs", which may not be even computable.

To be completely frank, though, I do not believe that it's for Nixpkgs to be solving Flakes problems in the first place.
