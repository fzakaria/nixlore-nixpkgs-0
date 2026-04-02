From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: disable vectorized CRC32 when cross-compiling for s390x
Date: Thu, 02 Apr 2026 19:14:52 +0000
Message-ID: <505640.rc3029869424@nixpkgs.nixlore.dev>
In-Reply-To: <505640.patch.dcb1e1215068@nixpkgs.nixlore.dev>
References: <505640@nixpkgs.nixlore.dev> <505640.patch.dcb1e1215068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505640#discussion_r3029869424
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
> +  # Fix s390x vectorized CRC32 build by passing VGFMAFLAG through configure.
> +  patches = lib.optional stdenv.hostPlatform.isS390 ./fix-s390x-vgfmaflag.patch;

Hey you know I just thought, this patch won't hurt any other user, and it would be easier to spot it doesn't apply on the next version if you'd apply it unconditionally. You'd have to make the PR target branch `staging` though. If you agree to this, please mention this consideration in the comment too.
