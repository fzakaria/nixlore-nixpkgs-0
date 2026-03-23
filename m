From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell.compiler:_prevent_hadrian_from_setting_?= =?utf-8?q?libffi/gmp_flags_in_st=E2=80=A6?=
Date: Mon, 23 Mar 2026 22:15:41 +0000
Message-ID: <501983.rc2977891674@nixpkgs.nixlore.dev>
In-Reply-To: <501983.patch.371b41adec9d@nixpkgs.nixlore.dev>
References: <501983@nixpkgs.nixlore.dev> <501983.patch.371b41adec9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501983#discussion_r2977891674
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -325,6 +325,10 @@
>          ./ghc-9.6-or-later-docs-sphinx-9.patch
>        ]
>  
> +      ++ lib.optionals (stdenv.hostPlatform != stdenv.targetPlatform || stdenv.buildPlatform != stdenv.hostPlatform) [

Should we start using https://github.com/NixOS/nixpkgs/blob/03552bcd456bf0b2c13c2dfc733fe1c8c9dc8529/lib/systems/default.nix#L44 going forward?
