From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Sat, 18 Oct 2025 08:55:25 +0000
Message-ID: <452963.rc2441854877@nixpkgs.nixlore.dev>
In-Reply-To: <452963.rc2441474889@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.rc2441474889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2441854877
X-GitHub-Login: zaninime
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

I'll add it back, but tbh, I find it making the derivation even more brittle and harder to update automatically. Let's hope the author of the software doesn't shuffle around files and declarations.
