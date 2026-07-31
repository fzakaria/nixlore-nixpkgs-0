From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 31 Jul 2026 11:41:11 +0000
Message-ID: <539937.rc3690171141@nixpkgs.nixlore.dev>
In-Reply-To: <539937.patch.90572a738389@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.patch.90572a738389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3690171141
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/default.nix b/pkgs/development/ada-modules/gprbuild/default.nix
> @@ -7,7 +7,7 @@
>    xmlada,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

This should use `finalAttrs` rather than `rec`.
