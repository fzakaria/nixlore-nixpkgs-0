From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libkkc: drop
Date: Thu, 28 Aug 2025 00:20:58 +0000
Message-ID: <437721.patch.84aad828626d@nixpkgs.nixlore.dev>
In-Reply-To: <437721@nixpkgs.nixlore.dev>
References: <437721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437721/commits/84aad828626d38c01f8ca89d6a99ffefe89a4b3c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkkc/package.nix | 67 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 67 deletions(-)
 delete mode 100644 pkgs/by-name/li/libkkc/package.nix

diff --git a/pkgs/by-name/li/libkkc/package.nix b/pkgs/by-name/li/libkkc/package.nix
deleted file mode 100644
index 0788ab0cc610..000000000000
--- a/pkgs/by-name/li/libkkc/package.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  vala,
-  gobject-introspection,
-  intltool,
-  python3,
-  glib,
-  pkg-config,
-  libgee,
-  json-glib,
-  marisa,
-  libkkc-data,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libkkc";
-  version = "0.3.5";
-
-  src = fetchurl {
-    url = "${meta.homepage}/releases/download/v${version}/${pname}-${version}.tar.gz";
-    sha256 = "89b07b042dae5726d306aaa1296d1695cb75c4516f4b4879bc3781fe52f62aef";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "build-python3.patch";
-      url = "https://github.com/ueno/libkkc/commit/ba1c1bd3eb86d887fc3689c3142732658071b5f7.patch";
-      hash = "sha256-4IVpcJJFrxmxJGNiRHteleAa6trOwbvMHRTE/qyjOPY=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    vala
-    gobject-introspection
-    python3
-    python3.pkgs.marisa
-    intltool
-    glib
-    pkg-config
-  ];
-
-  buildInputs = [
-    marisa
-    libkkc-data
-  ];
-  enableParallelBuilding = true;
-
-  propagatedBuildInputs = [
-    libgee
-    json-glib
-  ];
-
-  postInstall = ''
-    ln -s ${libkkc-data}/lib/libkkc/models $out/share/libkkc/models
-  '';
-
-  meta = with lib; {
-    broken = true;
-    description = "Japanese Kana Kanji conversion input method library";
-    homepage = "https://github.com/ueno/libkkc";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d76cbfa469b4..bd97176bbf12 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1379,6 +1379,7 @@ mapAliases {
   libiconv-darwin = darwin.libiconv; # Added 2024-09-22
   libixp_hg = libixp; # Added 2022-04-25
   libjpeg_drop = throw "'libjpeg_drop' has been renamed to/replaced by 'libjpeg_original'"; # Converted to throw 2024-10-17
+  libkkc = throw "'libkkc' has been removed due to lack of maintenance. Consider using anthy instead"; # added 2025-08-28
   libkkc-data = throw "'libkkc-data' has been removed as it depended on libkkc which was removed"; # Added 2025-08-28
   liblastfm = throw "'liblastfm' has been renamed to/replaced by 'libsForQt5.liblastfm'"; # Converted to throw 2024-10-17
   liblinphone = throw "'liblinphone' has been moved to 'linphonePackages.liblinphone'"; # Added 2025-09-20
