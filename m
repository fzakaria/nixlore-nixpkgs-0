From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Fri, 15 Aug 2025 04:47:51 +0000
Message-ID: <427944.rc2278221998@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.b592c8b91213@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.b592c8b91213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2278221998
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
> @@ -83,7 +82,13 @@ let
> [...]
>        clr = self.callPackage ./clr { };
>  
> -      aotriton = self.callPackage ./aotriton { };
> +      aotriton = self.callPackage ./aotriton {
> +        # aotriton's so segfaults on import inside std::__detail::_Prime_rehash_policy::_M_next_bkt
> +        # for yet to be diagnosed reasons when using rocm toolchain
> +        # this is going to be a problem for next release because it uses ROCm/aiter and will
> +        # need amdclang but we can bodge for now and stay on gcc

Can we link a source for this issue in the comment?
