From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuked-md: fix build with cmake4
Date: Sun, 19 Oct 2025 05:35:19 +0000
Message-ID: <453435.patch.03795ff8c80e@nixpkgs.nixlore.dev>
In-Reply-To: <453435@nixpkgs.nixlore.dev>
References: <453435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453435/commits/03795ff8c80ea8582eb3123fe3bb25a1d968222c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuked-md/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nuked-md/package.nix b/pkgs/by-name/nu/nuked-md/package.nix
index 41db685d2755..71af5135a9bd 100644
--- a/pkgs/by-name/nu/nuked-md/package.nix
+++ b/pkgs/by-name/nu/nuked-md/package.nix
@@ -41,7 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
   #   FOUND.
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace 'SDL2 REQUIRED' 'SDL2'
+      --replace 'SDL2 REQUIRED' 'SDL2' \
+      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
+    # CMake 3.0 is deprecated and is no longer supported by CMake > 4
+    # https://github.com/NixOS/nixpkgs/issues/445447
   '';
 
   strictDeps = true;
