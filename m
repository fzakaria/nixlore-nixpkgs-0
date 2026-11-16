From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kcp: 1.7 -> 2.1.1
Date: Mon, 16 Nov 2026 22:26:53 +0000
Message-ID: <589207.patch.99bff15f0015@nixpkgs.nixlore.dev>
In-Reply-To: <589207@nixpkgs.nixlore.dev>
References: <589207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589207/commits/99bff15f001514b977b41a78dd40949de853aaf5
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/skywind3000/kcp/releases/tag/2.1.1
---
 pkgs/by-name/kc/kcp/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/kc/kcp/package.nix b/pkgs/by-name/kc/kcp/package.nix
index f1a5cdbb3d6d..1ce16c31a882 100644
--- a/pkgs/by-name/kc/kcp/package.nix
+++ b/pkgs/by-name/kc/kcp/package.nix
@@ -7,25 +7,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kcp";
-  version = "1.7";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "skywind3000";
     repo = "kcp";
-    rev = finalAttrs.version;
-    hash = "sha256-yW40x4T++4rB7hoabGN8qiSN7octyoUYEfE9oDlLxjU=";
+    tag = finalAttrs.version;
+    hash = "sha256-K0kPQ2YjwwHkbGelo3KNcl+PpDnbk/FxDxYMu+VDARM=";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
   meta = {
     description = "Fast and Reliable ARQ Protocol";
     homepage = "https://github.com/skywind3000/kcp";
+    changelog = "https://github.com/skywind3000/kcp/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.all;
