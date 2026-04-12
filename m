From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] tectonic-unwrapped: reorder expression arguments
Date: Sun, 12 Apr 2026 09:03:25 +0000
Message-ID: <509216.patch.a4bcccc9c1dd@nixpkgs.nixlore.dev>
In-Reply-To: <509216@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216/commits/a4bcccc9c1dd2e1c684c830ebdb3182e177175f9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tectonic-unwrapped/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tectonic-unwrapped/package.nix b/pkgs/by-name/te/tectonic-unwrapped/package.nix
index 7b8be90f7423..325744cdf537 100644
--- a/pkgs/by-name/te/tectonic-unwrapped/package.nix
+++ b/pkgs/by-name/te/tectonic-unwrapped/package.nix
@@ -10,13 +10,17 @@
   lib,
   clangStdenv,
   fetchFromGitHub,
+  fetchpatch2,
   rustPlatform,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
   fontconfig,
   harfbuzzFull,
   openssl,
-  pkg-config,
   icu,
-  fetchpatch2,
 }:
 
 let
@@ -61,7 +65,9 @@ buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-OMa89riyopKMQf9E9Fr7Qs4hFfEfjnDFzaSWFtkYUXE=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
 
   buildFeatures = [ "external-harfbuzz" ];
 
