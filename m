From: "afermg" <afermg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.kicad-python: 0.5.0 -> 0.8.0
Date: Thu, 03 Sep 2026 14:38:29 +0000
Message-ID: <559403.rc3925644185@nixpkgs.nixlore.dev>
In-Reply-To: <559403.patch.b3ec31093862@nixpkgs.nixlore.dev>
References: <559403@nixpkgs.nixlore.dev> <559403.patch.b3ec31093862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559403#discussion_r3925644185
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
> @@ -17,50 +18,60 @@ let
> [...]
> -    cp -r ${mbedtls} mbedtls
> -    chmod -R +w mbedtls
> -    cp -r ${nng} nng
> -    chmod -R +w nng
> -  '';
> -
>    dontUseCmakeConfigure = true;
> +  cmakeFlags = [

FETCHCONTENT_SOURCE_DIR_NNG bypasses FetchContent’s population steps, including the upstream PATCH_COMMAND. T packaged NNG lacks he fixes for CVE-2025-27809 and the AIO race from NNG #2208. Please pass an already-patched NNG source, e.g. via applyPatches, instead of the raw fetchFromGitHub result.
