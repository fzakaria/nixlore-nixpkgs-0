From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 18:42:36 +0000
Message-ID: <444470.rc2369838243@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369644194@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369644194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369838243
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -594,11 +595,17 @@ stdenvNoCC.mkDerivation {
> [...]
> +            echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_bin}/lib" >> $out
> +          ''
> +        else
> +          ''
> +            echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib" > $out
> +            echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib64" >> $out
> +            echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib32" >> $out
> +          '';

Shared libraries in cygwin generally go in `$bin`, and that's what's happening with cygwin1.dll.

We actually don't currently need this as long as `cygwin-nobin` is being used, but I'd like to leave open the option of building with a static link to `cygwin1.dll`.

I think in general we don't want to be linking it, because it's essentially the kernel of the operating system, and you don't want multiple instances of `cygwin1.dll` being used in a system.  That was my reasoning for `cygwin-nobin`.
