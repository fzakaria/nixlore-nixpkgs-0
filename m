From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.home-assistant-chip-wheels: fix cross compilation
Date: Thu, 30 Jul 2026 03:01:45 +0000
Message-ID: <547037.rc3679614711@nixpkgs.nixlore.dev>
In-Reply-To: <547037.patch.806660e79deb@nixpkgs.nixlore.dev>
References: <547037@nixpkgs.nixlore.dev> <547037.patch.806660e79deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547037#discussion_r3679614711
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
> @@ -272,6 +236,8 @@ stdenv.mkDerivation rec {
>      ''target_cc="${stdenv.cc.targetPrefix}cc"''
>      ''target_cxx="${stdenv.cc.targetPrefix}c++"''
>      ''target_ar="${stdenv.cc.targetPrefix}ar"''
> +    # Needed for cross-compilation
> +    ''pkg_config="${stdenv.cc.targetPrefix}pkg-config"''

Why not use `$PKG_CONFIG`?
