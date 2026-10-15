From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 06:14:03 +0000
Message-ID: <573885.rc4279693194@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4279693194
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocm-core/default.nix b/pkgs/development/rocm-modules/rocm-core/default.nix
> @@ -15,81 +15,88 @@
> [...]
>    padIfSingle = s: if lib.stringLength s == 1 then "0${s}" else s;
>  in
> -stdenv.mkDerivation (finalAttrs: {
> -  pname = "rocm-core";
> -  version = "7.2.4";
> +stdenv.mkDerivation (
> +  finalAttrs:
> +  let

Define this as a function in the outer let. That avoids the formatting needlessly indenting and confusing future git blame use.
