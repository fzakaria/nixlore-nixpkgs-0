From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 17:54:09 +0000
Message-ID: <444470.rc2369644194@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.145d9726f37e@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.145d9726f37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369644194
X-GitHub-Login: Ericson2314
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

Curious what motivated this
