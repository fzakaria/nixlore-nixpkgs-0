From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inlyne: fix build on darwin
Date: Fri, 06 Feb 2026 21:32:11 +0000
Message-ID: <487762.patch.bd5d5758ada7@nixpkgs.nixlore.dev>
In-Reply-To: <487762@nixpkgs.nixlore.dev>
References: <487762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487762/commits/bd5d5758ada78479c1bf8c66a186f631807e1995
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inlyne/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/inlyne/package.nix b/pkgs/by-name/in/inlyne/package.nix
index bbfe5db25c18..19606d2a8267 100644
--- a/pkgs/by-name/in/inlyne/package.nix
+++ b/pkgs/by-name/in/inlyne/package.nix
@@ -33,12 +33,13 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     installShellFiles
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
     pkg-config
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    oniguruma
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     fontconfig
     libxcursor
     libxi
@@ -47,7 +48,6 @@ rustPlatform.buildRustPackage rec {
     wayland
     libxkbcommon
     openssl
-    oniguruma
   ];
 
   # use system oniguruma since the bundled one fails to build with gcc15
