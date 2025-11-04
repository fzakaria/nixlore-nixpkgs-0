From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] {topfew, topfew-rs}: cleanup
Date: Tue, 04 Nov 2025 11:35:43 +0000
Message-ID: <458432.patch.c94424796e99@nixpkgs.nixlore.dev>
In-Reply-To: <458432@nixpkgs.nixlore.dev>
References: <458432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458432/commits/c94424796e997bcb56bf5065cdbef3d3aa81bb8b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topfew-rs/package.nix | 10 +++++-----
 pkgs/by-name/to/topfew/package.nix    | 11 +++++------
 2 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/to/topfew-rs/package.nix b/pkgs/by-name/to/topfew-rs/package.nix
index 53d726e1e18e..8a8488fc4076 100644
--- a/pkgs/by-name/to/topfew-rs/package.nix
+++ b/pkgs/by-name/to/topfew-rs/package.nix
@@ -4,24 +4,24 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "topfew-rs";
   version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "djc";
     repo = "topfew-rs";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-VlSLPcKw3LYGnmKk5YOkcGIizw1tqtKF2BykY+1MtvY=";
   };
 
   cargoHash = "sha256-NAM/s3m+ZqgHoX6GESgJOxr88sy4+JieWB8u8aKbW7Y=";
 
-  meta = with lib; {
+  meta = {
     description = "Rust implementation of Tim Bray's topfew tool";
     homepage = "https://github.com/djc/topfew-rs";
-    license = licenses.gpl3Only;
     maintainers = [ ];
+    license = lib.licenses.gpl3Only;
     mainProgram = "tf";
   };
-}
+})
diff --git a/pkgs/by-name/to/topfew/package.nix b/pkgs/by-name/to/topfew/package.nix
index 8e88803fe238..34a5da824c9b 100644
--- a/pkgs/by-name/to/topfew/package.nix
+++ b/pkgs/by-name/to/topfew/package.nix
@@ -5,14 +5,14 @@
   installShellFiles,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "topfew";
   version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "timbray";
     repo = "topfew";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-P3K3IhgYkrxmEG2l7EQDVWQ+P7fOjUMUFrlAnY+8NmI=";
   };
 
@@ -24,18 +24,17 @@ buildGoModule rec {
 
   ldflags = [
     "-s"
-    "-w"
   ];
 
   postInstall = ''
     installManPage doc/tf.1
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Finds the fields (or combinations of fields) which appear most often in a stream of records";
     homepage = "https://github.com/timbray/topfew";
-    license = licenses.gpl3Only;
     maintainers = [ ];
+    license = lib.licenses.gpl3Only;
     mainProgram = "tf";
   };
-}
+})
