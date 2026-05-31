From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{shiboken6{,-generator},pyside6}: enable strictDeps, structuredAttrs, fix cross
Date: Sun, 31 May 2026 13:01:40 +0000
Message-ID: <526288.rc3330246937@nixpkgs.nixlore.dev>
In-Reply-To: <526288.patch.0f922c3ea6f3@nixpkgs.nixlore.dev>
References: <526288@nixpkgs.nixlore.dev> <526288.patch.0f922c3ea6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526288#discussion_r3330246937
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -97,13 +97,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    buildInputs = (
>      if stdenv.hostPlatform.isLinux then
>        # qtwebengine fails under darwin
>        # see https://github.com/NixOS/nixpkgs/pull/312987
> -      packages ++ [ python.pkgs.qt6.qtwebengine ]
> +      packages
>      else
>        python.pkgs.qt6.darwinVersionInputs

Also this `python.pkgs.qt6.darwinVersionInputs` may need to be moved to `nativeBuildInputs`?
