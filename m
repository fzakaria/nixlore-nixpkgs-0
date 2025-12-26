From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Fri, 26 Dec 2025 17:42:07 +0000
Message-ID: <469378.rc2648494506@nixpkgs.nixlore.dev>
In-Reply-To: <469378.patch.d379fc21faa8@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev> <469378.patch.d379fc21faa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#discussion_r2648494506
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/clr/default.nix b/pkgs/development/rocm-modules/clr/default.nix
> @@ -280,6 +269,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      };
> +      spirv = callPackage ./test-isa-compat.nix {
> +        clr = finalAttrs.finalPackage;
> +        name = "spirv";
> +        offloadArches = [
> +          "amdgcnspirv"
> +        ];
> +      };

@GZGavinZhao fyi I refactored the test when applying
