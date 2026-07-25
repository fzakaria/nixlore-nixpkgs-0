From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: 0.5.3 -> 0.6.1
Date: Sat, 25 Jul 2026 22:04:27 +0000
Message-ID: <543607.rc3651136723@nixpkgs.nixlore.dev>
In-Reply-To: <543607.patch.d8ea41ef95df@nixpkgs.nixlore.dev>
References: <543607@nixpkgs.nixlore.dev> <543607.patch.d8ea41ef95df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543607#discussion_r3651136723
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supercell-wx/patches/libtiff-cxx.patch b/pkgs/by-name/su/supercell-wx/patches/libtiff-cxx.patch
> @@ -0,0 +1,22 @@
> [...]
> + find_package(QT NAMES Qt6
> +              COMPONENTS Gui
> +@@ -875,7 +875,7 @@ target_link_libraries(scwx-qt PUBLIC Qt${QT_VERSION_MAJOR}::Widgets
> +                                      qt6ct-widgets
> +                                      SQLite::SQLite3
> +                                      PNG::PNG
> +-                                     TIFF::TIFF
> ++                                     TIFF::tiffxx

Is this because upstream uses the 'module' CMake style (which I guess produces a monolithic `TIFF::TIFF` target vs. `nixpkgs` providing targets for `libtiff` via the 'config' style?
