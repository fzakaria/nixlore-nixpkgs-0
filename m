From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] criterion: 2.4.3 -> 2.5.0; boxfort: 0.1.5 -> 0.1.9
Date: Mon, 19 Oct 2026 19:57:16 +0000
Message-ID: <575983.rc4318219160@nixpkgs.nixlore.dev>
In-Reply-To: <575983.patch.41bb0fe3ce92@nixpkgs.nixlore.dev>
References: <575983@nixpkgs.nixlore.dev> <575983.patch.41bb0fe3ce92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575983#discussion_r4318219160
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/criterion/tests/001-version.nix b/pkgs/by-name/cr/criterion/tests/001-version.nix
> @@ -3,23 +3,26 @@
>    pkg-config,
>    criterion,
>  }:
> -stdenv.mkDerivation rec {
> -  name = "version-tester";
> +stdenv.mkDerivation (finalAttrs: {

nit: finalAttrs can be removed

-- or --

you could replace all uses of `version-tester` with ${finalAttrs.pname}. Up to you
