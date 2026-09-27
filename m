From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] libnvme: refactor mesonFlags
Date: Sun, 27 Sep 2026 20:41:03 +0000
Message-ID: <567637.patch.f82c2fb13e8b@nixpkgs.nixlore.dev>
In-Reply-To: <567637@nixpkgs.nixlore.dev>
References: <567637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567637/commits/f82c2fb13e8bd13199f4b051a7748baa33038d83
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnvme/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libnvme/package.nix b/pkgs/by-name/li/libnvme/package.nix
index ae6dd9e7def1..83e3266b0170 100644
--- a/pkgs/by-name/li/libnvme/package.nix
+++ b/pkgs/by-name/li/libnvme/package.nix
@@ -54,11 +54,21 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
-  mesonFlags = [
-    "-Ddocs=man"
-    (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
-    (lib.mesonBool "docs-build" withDocs)
-  ];
+  mesonFlags =
+    lib.mapAttrsToList lib.mesonEnable {
+      python = true;
+      openssl = true;
+      libdbus = false;
+      json-c = true;
+      keyutils = true;
+      liburing = false;
+    }
+    ++ lib.mapAttrsToList lib.mesonBool {
+      tests = finalAttrs.finalPackage.doCheck;
+      docs-build = withDocs;
+      examples = false;
+    }
+    ++ [ (lib.mesonOption "docs" "man") ];
 
   preConfigure = ''
     export KBUILD_BUILD_TIMESTAMP="$(date -u -d @$SOURCE_DATE_EPOCH)"
