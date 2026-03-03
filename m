From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Tue, 03 Mar 2026 10:52:57 +0000
Message-ID: <472655.rc2877562240@nixpkgs.nixlore.dev>
In-Reply-To: <472655.rc2874778925@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.rc2874778925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2877562240
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -136,7 +154,9 @@ stdenv.mkDerivation (
>            libxcb-render-util
>            libxcb-wm
>          ]
> -        ++ lib.optional libGLSupported libGL
> +        ++ lib.optionals libGLSupported [
> +          libGL
> +        ]

It kind of is tangent, but there is one instance where `lib.optional` was used to append a list, which is wrong, but works anyway without `__structuredAttrs`. This is now moved into a separate commit (and the no-op refactor is another separate commit).

I'm in camp "`lib.optional` considered harmful" after having it seen misused in multiple cases now.
