From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] sydbox: enable oci feature
Date: Tue, 24 Nov 2026 15:00:54 +0000
Message-ID: <592611.patch.1fcb4097ee37@nixpkgs.nixlore.dev>
In-Reply-To: <592611@nixpkgs.nixlore.dev>
References: <592611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592611/commits/1fcb4097ee37939d3885875332d52791e08e69a3
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sydbox/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 6b0fe0f9313b..b1afd37a449e 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitLab,
+  getconf,
   libseccomp,
   mandoc,
   nix-update-script,
@@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-hrNhWlBDUPV52ge4sRKSsqS06CpVL36mMkvYS7iOTpM=";
 
   nativeBuildInputs = [
+    getconf
     mandoc
     pkg-config
     scdoc
@@ -44,6 +46,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package=pandora_box"
   ];
 
+  buildFeatures = [ "syd/oci" ];
+
   # pandora's integration tests expect test binaries directly in target/
   postPatch = ''
     substituteInPlace pandora/Cargo.toml \
