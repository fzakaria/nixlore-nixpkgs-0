From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Sat, 18 Oct 2025 16:11:01 +0000
Message-ID: <452963.rc2442480245@nixpkgs.nixlore.dev>
In-Reply-To: <452963.rc2441474889@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.rc2441474889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2442480245
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
> @@ -15,82 +15,88 @@
> [...]
> -    substituteInPlace CMakeLists.txt \
> -      --replace "/usr/share" "share" \
> -      --replace "set(CMAKE_INSTALL_PREFIX" "#set(CMAKE_INSTALL_PREFIX"
>      substituteInPlace decoder_modules/m17_decoder/src/m17dsp.h \
> -      --replace "codec2.h" "codec2/codec2.h"
> -    # Since the __TIME_ and __DATE__ is canonicalized in the build,
> -    # use our qualified version shown in the programs window title.
> -    substituteInPlace core/src/version.h --replace "1.1.0" "$version"

I understand the idea, but I think it's best to set the version to the actual one, for easier user reference. The use of a variable for the substitution should make it easier for automatic updates and from what I seem this file exists and is updated for some years now, so it should exist like that for the foreseeable future (or like you said, we hope lol). Thanks for the change.
