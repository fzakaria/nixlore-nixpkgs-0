From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Mon, 02 Mar 2026 21:36:03 +0000
Message-ID: <472655.rc2874778925@nixpkgs.nixlore.dev>
In-Reply-To: <472655.patch.a200cf1dac3d@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.patch.a200cf1dac3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2874778925
X-GitHub-Login: doronbehar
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

This kind of diff hunk is good I think, but I find it tangent to the main point of this PR. Could you please avoid these `lib.{optional -> optionals}` changes and focus on the actual changes of the PR? Or alternatively, separate it to a different commit?
