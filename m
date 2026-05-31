From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] warzone2100: add Darwin app bundle support
Date: Sun, 31 May 2026 19:31:09 +0000
Message-ID: <523847.rc3330815361@nixpkgs.nixlore.dev>
In-Reply-To: <523847.rc3330398934@nixpkgs.nixlore.dev>
References: <523847@nixpkgs.nixlore.dev> <523847.rc3330398934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523847#discussion_r3330815361
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
> @@ -90,14 +92,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    substituteInPlace lib/exceptionhandler/dumpinfo.cpp \
> -                      --replace '"which "' '"${which}/bin/which "'
> -    substituteInPlace lib/exceptionhandler/exceptionhandler.cpp \
> -                      --replace "which %s" "${which}/bin/which %s"
> -    substituteInPlace CMakeLists.txt \
> -      --replace-fail "CONFIGURE_WZ_COMPILER_WARNINGS()" ""
> -  '';
> +  postPatch =

It actually does! It's some kind of intermediary release that I have to recreate.
