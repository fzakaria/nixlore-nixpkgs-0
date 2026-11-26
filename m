From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack-reference: add cmakeConfigModules/hasCmakeConfigModules
Date: Thu, 26 Nov 2026 13:20:45 +0000
Message-ID: <593624.rc4708938191@nixpkgs.nixlore.dev>
In-Reply-To: <593624.patch.e87ba3204aad@nixpkgs.nixlore.dev>
References: <593624@nixpkgs.nixlore.dev> <593624.patch.e87ba3204aad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593624#discussion_r4708938191
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lapack-reference/package.nix b/pkgs/by-name/la/lapack-reference/package.nix
> @@ -97,7 +97,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  passthru.tests = {
> +    tests.pkg-config = testers.hasPkgConfigModules {
> +      package = finalAttrs.finalPackage;
> +    };
> +    tests.cmake-config = testers.hasCmakeConfigModules {
> +      package = finalAttrs.finalPackage;
> +    };
> +  };

We don't unneeded nesting here.

```suggestion
  passthru.tests = {
    pkg-config = testers.hasPkgConfigModules {
      package = finalAttrs.finalPackage;
    };
    cmake-config = testers.hasCmakeConfigModules {
      package = finalAttrs.finalPackage;
    };
  };
```
