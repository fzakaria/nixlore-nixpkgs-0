From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-guppy: unstable-2023-10-04 -> 0.17.25
Date: Sun, 15 Feb 2026 16:30:01 +0000
Message-ID: <490738.patch.2ad497f75b37@nixpkgs.nixlore.dev>
In-Reply-To: <490738@nixpkgs.nixlore.dev>
References: <490738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490738/commits/2ad497f75b37ef80ddcdc8d8696270bbd8a7d84c
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-guppy/package.nix | 27 ++++++++++++++++---------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-guppy/package.nix b/pkgs/by-name/ca/cargo-guppy/package.nix
index 32de7e285a4d..d899b7329d9c 100644
--- a/pkgs/by-name/ca/cargo-guppy/package.nix
+++ b/pkgs/by-name/ca/cargo-guppy/package.nix
@@ -1,23 +1,24 @@
 {
-  lib,
-  rustPlatform,
   fetchFromGitHub,
-  pkg-config,
+  lib,
+  nix-update-script,
   openssl,
+  pkg-config,
+  rustPlatform,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-guppy";
-  version = "unstable-2023-10-04";
+  version = "0.17.25";
 
   src = fetchFromGitHub {
     owner = "guppy-rs";
     repo = "guppy";
-    rev = "837d0ae762b9ae79cc8ca5d629842e5ca34293b4";
-    sha256 = "sha256-LWU1yAD/f9w5m522vcKP9D2JusGkwzvfGSGstvFGUpk=";
+    tag = "guppy-${finalAttrs.version}";
+    hash = "sha256-wH14RCNjqbuJsyJdV3Vthulyd5GbLdfpoojK3F2muwM=";
   };
 
-  cargoHash = "sha256-nNbCQ/++gm2S+xFbE5t9U9gQR8E2fVWE4kh73wgbAwQ=";
+  cargoHash = "sha256-fNbuVXFCqrQPT0q00VkOVXm1H7/7HjuK9JYZ0TRxMJk=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -27,19 +28,25 @@ rustPlatform.buildRustPackage {
     "-p"
     "cargo-guppy"
   ];
+
   cargoTestFlags = [
     "-p"
     "cargo-guppy"
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=guppy-(.*)" ];
+  };
+
   meta = {
+    changelog = "https://github.com/guppy-rs/guppy/releases/tag/${finalAttrs.src.tag}";
     description = "Command-line frontend for guppy";
-    mainProgram = "cargo-guppy";
     homepage = "https://github.com/guppy-rs/guppy/tree/main/cargo-guppy";
     license = with lib.licenses; [
       mit # or
       asl20
     ];
+    mainProgram = "cargo-guppy";
     maintainers = [ ];
   };
-}
+})
