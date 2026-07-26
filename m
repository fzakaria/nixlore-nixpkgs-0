From: "dpaulat" <dpaulat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: 0.5.3 -> 0.6.1
Date: Sun, 26 Jul 2026 00:29:22 +0000
Message-ID: <543607.rc3651354618@nixpkgs.nixlore.dev>
In-Reply-To: <543607.rc3651136723@nixpkgs.nixlore.dev>
References: <543607@nixpkgs.nixlore.dev> <543607.rc3651136723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543607#discussion_r3651354618
X-GitHub-Login: dpaulat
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

Yes, that is my understanding, but I'm not too sure about the CMake internals. To invoke libtiff, the code uses boost::gil, which makes use of C++ template tags. Without `TIFF::tiffxx`, I get linker errors due to missing C++ symbols.
