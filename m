From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: disable vectorized CRC32 when cross-compiling for s390x
Date: Thu, 02 Apr 2026 19:16:13 +0000
Message-ID: <505640.rc3029875732@nixpkgs.nixlore.dev>
In-Reply-To: <505640.patch.dcb1e1215068@nixpkgs.nixlore.dev>
References: <505640@nixpkgs.nixlore.dev> <505640.patch.dcb1e1215068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505640#discussion_r3029875732
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -46,6 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
>        hash = "sha256-uzKaCizQJ00FUZ1hxmfAYuBpkNcuEl7i36jeZPARnRY=";
>      };
>  
> +  # https://github.com/madler/zlib/commit/60ab906ea29f4f67204c4398be4ec5af8d7e87c7

`fetchpatch` doesn't work in this expression? (I know some packages deep in the bootstrap chain can't use `fetchpatch`, but I'm not sure if `zlib` is one of them).
