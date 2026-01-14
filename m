From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: expose all binaries under support dir
Date: Wed, 14 Jan 2026 13:48:58 +0000
Message-ID: <448011.rc2690498474@nixpkgs.nixlore.dev>
In-Reply-To: <448011.rc2681239437@nixpkgs.nixlore.dev>
References: <448011@nixpkgs.nixlore.dev> <448011.rc2681239437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448011#discussion_r2690498474
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -179,7 +179,11 @@ stdenv.mkDerivation (finalAttrs: {
>    postFixup = ''
>      mkdir -p "$out/bin"
>      ln -s "${pkg_path}/ghidraRun" "$out/bin/ghidra"
> -    ln -s "${pkg_path}/support/analyzeHeadless" "$out/bin/ghidra-analyzeHeadless"
> +    for bin ${pkg_path}/support/*; do

:facepalm:
