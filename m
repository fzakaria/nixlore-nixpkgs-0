From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo{,0}: fix darwin build with std::from_chars polyform
Date: Mon, 19 Oct 2026 16:17:08 +0000
Message-ID: <575763.rc4316154032@nixpkgs.nixlore.dev>
In-Reply-To: <575763.rc4316079426@nixpkgs.nixlore.dev>
References: <575763@nixpkgs.nixlore.dev> <575763.rc4316079426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575763#discussion_r4316154032
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podofo/package.nix b/pkgs/by-name/po/podofo/package.nix
> @@ -46,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
>      zlib
>    ];
>  
> +  # a hack to bypass an expectation for the apple clang compiler
> +  env.CXXFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-D__apple_build_version__=17000000";
> +

Your version sets `CXXFLAGS = ""` on Linux, that is why those rebuilt too. Let's avoid the unneeded rebuilds.
