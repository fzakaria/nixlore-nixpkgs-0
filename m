From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Sat, 22 Aug 2026 11:43:28 +0000
Message-ID: <539937.rc3835927169@nixpkgs.nixlore.dev>
In-Reply-To: <539937.patch.3cfe668d2f3e@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.patch.3cfe668d2f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3835927169
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
> @@ -108,6 +109,7 @@ stdenv.mkDerivation {
>    patches = thisSpark.patches or [ ];
>  
>    nativeBuildInputs = [
> +    clang

Could you replace this with `stdenv.cc`, or does ocamlc specifically ask for clang? Just for non-darwin platforms which use gcc.
