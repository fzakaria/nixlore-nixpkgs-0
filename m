From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] lomiri.lomiri-thumbnailer: Fix build with Boost 1.89
Date: Mon, 23 Feb 2026 21:51:48 +0000
Message-ID: <493457.patch.d08b09fb652b@nixpkgs.nixlore.dev>
In-Reply-To: <493457@nixpkgs.nixlore.dev>
References: <493457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493457/commits/d08b09fb652bce2521998522974c027edd603fbe
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/services/lomiri-thumbnailer/default.nix        | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
index ef3ef0f8b044..a19023f42b5d 100644
--- a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
@@ -76,6 +76,14 @@ stdenv.mkDerivation (finalAttrs: {
     # Tests run in parallel to other builds, don't suck up cores
     substituteInPlace tests/headers/compile_headers.py \
       --replace-fail 'max_workers=multiprocessing.cpu_count()' "max_workers=1"
+  ''
+  # https://gitlab.com/ubports/development/core/lomiri-thumbnailer/-/merge_requests/31
+  # Too simple to bother with fetchpatch
+  + ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'find_package(Boost COMPONENTS filesystem iostreams regex system REQUIRED)' \
+        'find_package(Boost COMPONENTS filesystem iostreams regex REQUIRED)'
   '';
 
   strictDeps = true;
