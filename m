From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: 2511 -> 2512
Date: Mon, 08 Dec 2025 00:53:31 +0000
Message-ID: <468350.rc2596762804@nixpkgs.nixlore.dev>
In-Reply-To: <468350.patch.14c8db99b232@nixpkgs.nixlore.dev>
References: <468350@nixpkgs.nixlore.dev> <468350.patch.14c8db99b232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468350#discussion_r2596762804
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -202,8 +201,21 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +  preConfigure = ''
> +    if [ "$(getconf PAGESIZE)" != "4096" ]; then
> +      echo "Disabling checkPhase due to non-4K pagesize environment"
> +      unset doCheck
> +      cmakeFlagsArray+=("-DBUILD_TESTING:BOOL=FALSE")
> +    else
> +      echo "checkPhase stays enabled"
> +      cmakeFlagsArray+=("-DBUILD_TESTING:BOOL=TRUE")

```suggestion
      echo "Keeping checkPhase as-is"
      cmakeFlagsArray+=("${lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck}")
```

preserves the existing logic (minus the `.finalPackage` bit, that didn't make sense to me.)
