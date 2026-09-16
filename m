From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 159.3 -> 160.4
Date: Wed, 16 Sep 2026 16:00:02 +0000
Message-ID: <562180.rc4028079250@nixpkgs.nixlore.dev>
In-Reply-To: <562180.rc4028068774@nixpkgs.nixlore.dev>
References: <562180@nixpkgs.nixlore.dev> <562180.rc4028068774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562180#discussion_r4028079250
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
> @@ -118,6 +118,20 @@ stdenv.mkDerivation {
> [...]
> +      --replace-fail "addLinux(x64, x86){" "addLinux(x64, x86){
> +          compilerPrefix = '${stdenv.cc}/bin/'"
> +    substituteInPlace Arc/extensions/freetype/build.gradle \
> +      --replace-fail "addLinux(x64, x86)" "addLinux(x64, x86)
> +      each({it.os == Linux}){ compilerPrefix = '${stdenv.cc}/bin/' }"
> +    substituteInPlace Arc/extensions/filedialogs/build.gradle \
> +      --replace-fail "addLinux(x64, x86)" "addLinux(x64, x86)
> +      each({it.os == Linux}){ compilerPrefix = '${stdenv.cc}/bin/' }"

Well except backend-sdl. Why the difference there? I'm not too familiar with gradle.
