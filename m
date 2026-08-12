From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gzip: inline handling of `$GZIP_NO_TIMESTAMPS`
Date: Wed, 12 Aug 2026 21:57:08 +0000
Message-ID: <550738.rc3770634507@nixpkgs.nixlore.dev>
In-Reply-To: <550738.patch.90e5bacbb383@nixpkgs.nixlore.dev>
References: <550738@nixpkgs.nixlore.dev> <550738.patch.90e5bacbb383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550738#discussion_r3770634507
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
> @@ -76,13 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
>    + lib.optionalString stdenv.hostPlatform.isCygwin ''
>      mv $out/bin/{,.}gzip.exe
>      ln -s .gzip.exe $out/bin/gzip
> -  ''
> -  # run gzip with "-n" when $GZIP_NO_TIMESTAMPS (set by stdenv's setup.sh) is set to stop gzip from adding timestamps
> -  # to archive headers: https://github.com/NixOS/nixpkgs/issues/86348
> -  # if changing so that there's no longer a .gzip-wrapped then update copy in make-bootstrap-tools.nix

This still needs to be done in `pkgs/stdenv/linux/stdenv-bootstrap-tools.nix` and `pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix` (both of which were split from their respective `make-bootstrap-tools.nix`es).
