From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: add fix-point argument support
Date: Wed, 22 Oct 2025 09:59:28 +0000
Message-ID: <454428.rc2451363682@nixpkgs.nixlore.dev>
In-Reply-To: <454428.patch.e4eada8e47dc@nixpkgs.nixlore.dev>
References: <454428@nixpkgs.nixlore.dev> <454428.patch.e4eada8e47dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454428#discussion_r2451363682
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -97,7 +97,11 @@ let
>      "wheel"
>    ];
>  
> -  cleanAttrs = flip removeAttrs [
> +in
> +lib.extendMkDerivation {
> +  constructDrv = python.stdenv.mkDerivation;

This PR doesn't provide a way to specify `stdenv`, which breaks the current interface.

We need to settle the `stdenv` specification first before we could move on to take fixed-point arguments. This is also why #271387 is blocked by #271762.
