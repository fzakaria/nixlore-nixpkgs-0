From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] amrnb: drop
Date: Thu, 19 Nov 2026 12:29:36 +0000
Message-ID: <590411.patch.b2ea372146ac@nixpkgs.nixlore.dev>
In-Reply-To: <590411@nixpkgs.nixlore.dev>
References: <590411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590411/commits/b2ea372146ac9d177dd66675a6e128c37a7e7686
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amrnb/package.nix | 40 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/am/amrnb/package.nix

diff --git a/pkgs/by-name/am/amrnb/package.nix b/pkgs/by-name/am/amrnb/package.nix
deleted file mode 100644
index 0ebd741fdc9a..000000000000
--- a/pkgs/by-name/am/amrnb/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-}:
-
-stdenv.mkDerivation {
-  pname = "amrnb";
-  version = "11.0.0.0";
-  srcAmr = fetchurl {
-    url = "https://www.3gpp.org/ftp/Specs/latest/Rel-11/26_series/26104-b00.zip";
-    sha256 = "1wf8ih0hk7w20vdlnw7jb7w73v15hbxgbvmq4wq7h2ghn0j8ppr3";
-  };
-
-  src = fetchurl {
-    url = "http://www.penguin.cz/~utx/ftp/amr/amrnb-11.0.0.0.tar.bz2";
-    sha256 = "1qgiw02n2a6r32pimnd97v2jkvnw449xrqmaxiivjy2jcr5h141q";
-  };
-
-  nativeBuildInputs = [ unzip ];
-
-  configureFlags = [
-    "--cache-file=config.cache"
-    "--with-downloader=true"
-  ];
-
-  postConfigure = ''
-    cp $srcAmr 26104-b00.zip
-  '';
-
-  meta = {
-    homepage = "http://www.penguin.cz/~utx/amr";
-    description = "AMR Narrow-Band Codec";
-    # The wrapper code is free, but not the libraries from 3gpp.
-    # It's a source code reference implementation with patents and licenses on
-    # some countries, not redistributable.
-    license = lib.licenses.unfree;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 626440a38a7e..1290cabc4348 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -302,6 +302,7 @@ mapAliases {
   AMB-plugins = amb-plugins; # Added 2026-02-08
   amber-theme = throw "'amber-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   amdvlk = throw "'amdvlk' has been removed since it was deprecated by AMD. Its replacement, RADV, is enabled by default."; # Added 2025-09-20
+  amrnb = throw "'amrnb' has been removed as upstream no longer exists"; # Added 2026-11-19
   ams-lv2 = throw "'ams-lv2' has been removed due to being archived upstream."; # Added 2025-10-26
   analyze-build = throw "'analyze-build' hase been removed a a stand-alone binary, please use 'clang-tools' instead."; # Added 2026-10-24
   ananicy = throw "'ananicy' has been removed due to being archived upstream. Use ananicy-cpp instead."; # Added 2026-07-14
