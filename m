From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ibus-engines.kkc: drop
Date: Thu, 28 Aug 2025 00:20:56 +0000
Message-ID: <437721.patch.689bb003be33@nixpkgs.nixlore.dev>
In-Reply-To: <437721@nixpkgs.nixlore.dev>
References: <437721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437721/commits/689bb003be33e8558ca159f104925df8d5b7795b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-kkc/default.nix         | 46 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 2 files changed, 48 deletions(-)
 delete mode 100644 pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix
deleted file mode 100644
index 93cc1b9daa4a..000000000000
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  vala,
-  intltool,
-  pkg-config,
-  libkkc,
-  ibus,
-  skkDictionaries,
-  gtk3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ibus-kkc";
-  version = "1.5.22";
-
-  src = fetchurl {
-    url = "${meta.homepage}/releases/download/v${version}/${pname}-${version}.tar.gz";
-    sha256 = "1kj74c9zy9yxkjx7pz96mzqc13cf10yfmlgprr8sfd4ay192bzi2";
-  };
-
-  nativeBuildInputs = [
-    vala
-    intltool
-    pkg-config
-  ];
-
-  buildInputs = [
-    libkkc
-    ibus
-    gtk3
-  ];
-
-  postInstall = ''
-    ln -s ${skkDictionaries.l}/share/skk $out/share/skk
-  '';
-
-  meta = with lib; {
-    isIbusEngine = true;
-    description = "Libkkc (Japanese Kana Kanji input method) engine for ibus";
-    homepage = "https://github.com/ueno/ibus-kkc";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9a1f523aa80..6c0d7da1edb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2474,8 +2474,6 @@ with pkgs;
 
     hangul = callPackage ../tools/inputmethods/ibus-engines/ibus-hangul { };
 
-    kkc = callPackage ../tools/inputmethods/ibus-engines/ibus-kkc { };
-
     libpinyin = callPackage ../tools/inputmethods/ibus-engines/ibus-libpinyin { };
 
     libthai = callPackage ../tools/inputmethods/ibus-engines/ibus-libthai { };
