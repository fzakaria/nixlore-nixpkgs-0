From: "Derek Povah" <derek@derekpovah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliamp: build with same ldflags as project makefile
Date: Fri, 21 Aug 2026 16:08:53 +0000
Message-ID: <555123.patch.3c20022a66f8@nixpkgs.nixlore.dev>
In-Reply-To: <555123@nixpkgs.nixlore.dev>
References: <555123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555123/commits/3c20022a66f801631f2b6db4e9ad3c297909d917
X-GitHub-Login: derekpovah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliamp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
index 25812ca0bb5f..f001ba3f80e4 100644
--- a/pkgs/by-name/cl/cliamp/package.nix
+++ b/pkgs/by-name/cl/cliamp/package.nix
@@ -12,6 +12,7 @@
   ffmpeg,
   flac,
   yt-dlp,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -27,6 +28,13 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-KYjP6qEINdSlcDSEMKxMwDfXzuQPAQSe4oZh+o4PrFs=";
 
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   nativeBuildInputs = [
     pkg-config
     makeWrapper
