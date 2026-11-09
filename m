From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] realm: fix build with system aws-lc
Date: Mon, 09 Nov 2026 21:39:02 +0000
Message-ID: <585713.patch.58d184855289@nixpkgs.nixlore.dev>
In-Reply-To: <585713@nixpkgs.nixlore.dev>
References: <585713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585713/commits/58d184855289adf3c36598d41820e59c52ec54d0
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/realm/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/realm/package.nix b/pkgs/by-name/re/realm/package.nix
index 33c2cdc2083c..5ea403be8d6e 100644
--- a/pkgs/by-name/re/realm/package.nix
+++ b/pkgs/by-name/re/realm/package.nix
@@ -1,6 +1,7 @@
 {
-  cmake,
+  aws-lc,
   lib,
+  pkg-config,
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
@@ -21,10 +22,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-kuoYEGn419LtJRGoWzlvgclkjW0zh94XX6OvCsa5Hfc=";
 
   nativeBuildInputs = [
-    cmake
-    rustPlatform.bindgenHook
+    pkg-config
   ];
 
+  buildInputs = [ aws-lc ];
+
   env.RUSTC_BOOTSTRAP = 1;
 
   passthru = {
