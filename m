From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unity-test: use normal python
Date: Tue, 29 Jul 2025 14:53:46 +0000
Message-ID: <429380.patch.25db51a52698@nixpkgs.nixlore.dev>
In-Reply-To: <429380@nixpkgs.nixlore.dev>
References: <429380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429380/commits/25db51a526986cbdae592e62dceb96ee89dd5e38
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Minimal is for solving bootstrapping problems and should not be
used without a good reason to do so.
---
 pkgs/by-name/un/unity-test/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unity-test/package.nix b/pkgs/by-name/un/unity-test/package.nix
index 9adc30e47b03..b8e800567c6c 100644
--- a/pkgs/by-name/un/unity-test/package.nix
+++ b/pkgs/by-name/un/unity-test/package.nix
@@ -6,7 +6,7 @@
   meson,
   ninja,
   ruby,
-  python3Minimal,
+  python3,
   nix-update-script,
   testers,
   iniparser,
@@ -66,13 +66,13 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     meson
     ninja
-    python3Minimal
+    python3
     validatePkgConfig
   ];
 
   # For the helper shebangs
   buildInputs = [
-    python3Minimal
+    python3
     ruby
   ];
 
