From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msnake: fix build with gcc15
Date: Sat, 21 Feb 2026 14:52:03 +0000
Message-ID: <492799.patch.df20f86e83af@nixpkgs.nixlore.dev>
In-Reply-To: <492799@nixpkgs.nixlore.dev>
References: <492799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492799/commits/df20f86e83afb3ea7a002e3bca8ffe9ce85a762f
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msnake/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ms/msnake/package.nix b/pkgs/by-name/ms/msnake/package.nix
index fac1933ab265..d5a3d8a391b0 100644
--- a/pkgs/by-name/ms/msnake/package.nix
+++ b/pkgs/by-name/ms/msnake/package.nix
@@ -19,11 +19,16 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      "cmake_minimum_required(VERSION 2.8.4)" \
-      "cmake_minimum_required(VERSION 4.0)"
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        "cmake_minimum_required(VERSION 2.8.4)" \
+        "cmake_minimum_required(VERSION 4.0)" \
+      --replace-fail "project(msnake)" "project(msnake C)"
   '';
 
+  # fixes: error: conflicting types for 'display_highscore'
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   nativeBuildInputs = [
     cmake
   ];
