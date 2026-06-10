From: "wduo87391" <wduo87391@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] project-graph: 3.0.7 -> 3.0.8
Date: Wed, 10 Jun 2026 13:19:56 +0000
Message-ID: <527094.rc3388624116@nixpkgs.nixlore.dev>
In-Reply-To: <527094.rc3383652272@nixpkgs.nixlore.dev>
References: <527094@nixpkgs.nixlore.dev> <527094.rc3383652272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527094#discussion_r3388624116
X-GitHub-Login: wduo87391
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
> @@ -53,6 +63,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    '';
>  
>    preBuild = ''
> +    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $(pkg-config --cflags Qt6WebEngineWidgets)"
> +    export NIX_LDFLAGS="$NIX_LDFLAGS $(pkg-config --libs Qt6WebEngineWidgets)"
> +    export QMAKEPATH="${qt6.qtbase}/lib:${qt6.qtwebengine}/lib"

I have conducted a controlled investigation to trace the root cause.

The failure is completely isolated to missing QtWebEngine include paths. The previous `QMAKEPATH` and `NIX_LDFLAGS` modifications were verified to be unnecessary and have been removed.

When building without the additional `NIX_CFLAGS_COMPILE` flag, compilation fails with:

`fatal error: QWebEngineView: No such file or directory`

Inspecting the generated compiler invocation shows that `cxx-qt-build` correctly adds include paths for `QtCore` and `QtWidgets`, but does not add the include path required for `QtWebEngineWidgets`, even though `build.rs` explicitly contains:

`cxx_qt_build::CxxQtBuilder::new().qt_module("WebEngineWidgets")`

As a result, the compiler never receives the path containing `QWebEngineView`.

I also compared the Cargo.lock files between v3.0.8 and the current master branch. The relevant dependencies (`cxx-qt`, `cxx-qt-build`, and `qt-build-utils`) are unchanged, so this does not appear to be caused by a dependency upgrade.

At this point, the added `NIX_CFLAGS_COMPILE` flag is the minimal change required to make the package build successfully.
