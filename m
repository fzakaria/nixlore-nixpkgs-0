From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack-reference: add cmakeConfigModules/hasCmakeConfigModules
Date: Thu, 26 Nov 2026 13:25:17 +0000
Message-ID: <593624.rc4708994735@nixpkgs.nixlore.dev>
In-Reply-To: <593624.rc4708938191@nixpkgs.nixlore.dev>
References: <593624@nixpkgs.nixlore.dev> <593624.rc4708938191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593624#discussion_r4708994735
X-GitHub-Login: SFrijters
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

Good catch thanks. Broke that when manually porting over from master to staging...
