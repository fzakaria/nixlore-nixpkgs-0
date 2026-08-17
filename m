From: "Charlie Graven" <charlie@graven.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ab-av1: add ffmpeg wrapper
Date: Mon, 17 Aug 2026 09:24:08 +0000
Message-ID: <553581.patch.174257bf708a@nixpkgs.nixlore.dev>
In-Reply-To: <553581@nixpkgs.nixlore.dev>
References: <553581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553581/commits/174257bf708a67ad600fa1b1dce142554ceb7427
X-GitHub-Login: chgrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ab-av1 runs ffmpeg directly, assuming it is in PATH. This ensures ffmpeg
with libvmaf, libsvtav1, and libopus support is available in PATH using
a wrapper.
---
 pkgs/by-name/ab/ab-av1/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ab/ab-av1/package.nix b/pkgs/by-name/ab/ab-av1/package.nix
index b9bb37c24765..6a521b5dad25 100644
--- a/pkgs/by-name/ab/ab-av1/package.nix
+++ b/pkgs/by-name/ab/ab-av1/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   installShellFiles,
   stdenv,
+  ffmpeg-headless,
+  makeWrapper,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,9 +21,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-XOXzWawdeGO5oqNlBOx0ZzMpdVTVidfak6AcfiZLFKY=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    wrapProgram $out/bin/ab-av1 \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          (ffmpeg-headless.override {
+            withSvtav1 = true;
+            withVmaf = true;
+            withOpus = true;
+          })
+        ]
+      }
+
     installShellCompletion --cmd ab-av1 \
       --bash <($out/bin/ab-av1 print-completions bash) \
       --fish <($out/bin/ab-av1 print-completions fish) \
