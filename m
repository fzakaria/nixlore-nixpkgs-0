From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supertuxkart-server: init at 1.5
Date: Thu, 26 Feb 2026 09:30:09 +0000
Message-ID: <494159.rc2857948298@nixpkgs.nixlore.dev>
In-Reply-To: <494159.patch.a434fa0b3693@nixpkgs.nixlore.dev>
References: <494159@nixpkgs.nixlore.dev> <494159.patch.a434fa0b3693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494159#discussion_r2857948298
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supertuxkart/package.nix b/pkgs/by-name/su/supertuxkart/package.nix
> @@ -93,29 +95,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      sqlite
>    ]
> -  ++ lib.optional (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isLinux) libopenglrecorder
> -  ++ lib.optional stdenv.hostPlatform.isLinux openal
> -  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    libsamplerate
> -  ];
> +  ++ lib.optionals (!serverOnly) (

@peterhoeg @SchweGELBin I refactored the supertuxkart package a bit.
