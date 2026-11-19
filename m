From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] amrwb: drop
Date: Thu, 19 Nov 2026 12:29:37 +0000
Message-ID: <590411.patch.c0ae2d5a86b7@nixpkgs.nixlore.dev>
In-Reply-To: <590411@nixpkgs.nixlore.dev>
References: <590411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590411/commits/c0ae2d5a86b764d3970c51e37cc71a07eb20e320
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amrwb/package.nix | 44 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/am/amrwb/package.nix

diff --git a/pkgs/by-name/am/amrwb/package.nix b/pkgs/by-name/am/amrwb/package.nix
deleted file mode 100644
index e2f28927c88f..000000000000
--- a/pkgs/by-name/am/amrwb/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "amrwb";
-  version = "11.0.0.0";
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  srcAmr = fetchurl {
-    url = "http://www.3gpp.org/ftp/Specs/archive/26_series/26.204/26204-b00.zip";
-    hash = "sha256-yIXERIP9RQLTVOyWVvLNwEaQUAFQUvjz7MHV4IyGn+w=";
-  };
-
-  src = fetchurl {
-    url = "https://slackware.uk/sbosrcarch/by-name/audio/amrwb/amrwb-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-XK9ZsUSAsM0qe6u4vkcsSvOf9MfJXxJ4EWVXBJpN1dw=";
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
-    cp $srcAmr 26204-b00.zip
-  '';
-
-  meta = {
-    homepage = "http://www.penguin.cz/~utx/amr";
-    description = "AMR Wide-Band Codec";
-    # The wrapper code is free, but not the libraries from 3gpp.
-    # It's a source code reference implementation with patents and licenses on
-    # some countries, not redistributable.
-    license = lib.licenses.unfree;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1290cabc4348..c4d0c3778a92 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -303,6 +303,7 @@ mapAliases {
   amber-theme = throw "'amber-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   amdvlk = throw "'amdvlk' has been removed since it was deprecated by AMD. Its replacement, RADV, is enabled by default."; # Added 2025-09-20
   amrnb = throw "'amrnb' has been removed as upstream no longer exists"; # Added 2026-11-19
+  amrwb = throw "'amrwb' has been removed as upstream no longer exists"; # Added 2026-11-19
   ams-lv2 = throw "'ams-lv2' has been removed due to being archived upstream."; # Added 2025-10-26
   analyze-build = throw "'analyze-build' hase been removed a a stand-alone binary, please use 'clang-tools' instead."; # Added 2026-10-24
   ananicy = throw "'ananicy' has been removed due to being archived upstream. Use ananicy-cpp instead."; # Added 2026-07-14
