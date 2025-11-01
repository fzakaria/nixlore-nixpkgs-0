From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sat, 01 Nov 2025 16:29:19 +0000
Message-ID: <455919.rc2483786761@nixpkgs.nixlore.dev>
In-Reply-To: <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2483786761
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -36,23 +48,21 @@ stdenv.mkDerivation rec {
> [...]
> -
> -  CXXFLAGS = [
> -    # GCC 13: error: 'uint32_t' has not been declared
> -    "-include cstdint"
> +    "-DSURGE_SKIP_STANDALONE=${flag (!buildStandalone)}"
> +    "-DSURGE_SKIP_VST3=${flag (!buildVST3)}"
> +    "-DSURGE_BUILD_LV2=${flag buildLV2}"
> +    "-DSURGE_BUILD_CLAP=${flag buildCLAP}"

Please use `lib.cmakeBool`.
