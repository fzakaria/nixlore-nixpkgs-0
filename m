From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{shiboken6{,-generator},pyside6}: enable strictDeps, structuredAttrs, fix cross
Date: Sun, 31 May 2026 11:40:32 +0000
Message-ID: <526288.rc3330149526@nixpkgs.nixlore.dev>
In-Reply-To: <526288.patch.41f7df1cc187@nixpkgs.nixlore.dev>
References: <526288@nixpkgs.nixlore.dev> <526288.patch.41f7df1cc187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526288#discussion_r3330149526
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
> @@ -25,16 +25,16 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
>      shiboken6-generator
>    ];
>  
> -  buildInputs = [
> -    python.pkgs.qt6.qtbase
> -  ]
> -  ++ lib.optionals stdenv.hostPlatform.isDarwin python.pkgs.qt6.darwinVersionInputs;
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin python.pkgs.qt6.darwinVersionInputs;

I need someone who can test on Darwin to verify if this needs to be moved to `nativeBuildInputs` as well - it looks like it?
