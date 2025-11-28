From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sv-lang: use wrapped versions of clang-tools
Date: Fri, 28 Nov 2025 05:54:01 +0000
Message-ID: <461994.rc2570552280@nixpkgs.nixlore.dev>
In-Reply-To: <461994.patch.ab8a6ebf62f8@nixpkgs.nixlore.dev>
References: <461994@nixpkgs.nixlore.dev> <461994.patch.ab8a6ebf62f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461994#discussion_r2570552280
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
> @@ -34,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DCMAKE_INSTALL_LIBDIR=lib"
>  
>      "-DSLANG_INCLUDE_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
> +
> +    # slang doesn't use C++20 modules; module scanning breaks with clang-scan-deps on macOS
> +    "-DCMAKE_CXX_SCAN_FOR_MODULES=OFF"

Should we guard this option with a isDarwin check?
