From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepfilternet: use forced system jemalloc
Date: Thu, 29 Oct 2026 21:33:06 +0000
Message-ID: <580691.patch.4c855c2a89b7@nixpkgs.nixlore.dev>
In-Reply-To: <580691@nixpkgs.nixlore.dev>
References: <580691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580691/commits/4c855c2a89b71753f71b2ef7f39825036204216b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deepfilternet/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/de/deepfilternet/package.nix b/pkgs/by-name/de/deepfilternet/package.nix
index aba04c170ecf..efa44e021fa6 100644
--- a/pkgs/by-name/de/deepfilternet/package.nix
+++ b/pkgs/by-name/de/deepfilternet/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
+  rust-jemalloc-sys,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,6 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildAndTestSubdir = "ladspa";
 
+  buildInputs = [
+    rust-jemalloc-sys
+  ];
+
   postInstall = ''
     mkdir $out/lib/ladspa
     mv $out/lib/libdeep_filter_ladspa${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/ladspa/
