From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix build for blast on darwin
Date: Fri, 15 May 2026 14:01:10 +0000
Message-ID: <520365.rc3248690532@nixpkgs.nixlore.dev>
In-Reply-To: <520365.patch.a6fbaa1536b3@nixpkgs.nixlore.dev>
References: <520365@nixpkgs.nixlore.dev> <520365.patch.a6fbaa1536b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520365#discussion_r3248690532
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blast/package.nix b/pkgs/by-name/bl/blast/package.nix
> @@ -118,6 +123,14 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>    patches = [ ./no_slash_bin.patch ];
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''

You may  focus on  `rm -f conftest.$ac_objext`, `rm -f conftest.err` ... 
the range of the patch is too wide
