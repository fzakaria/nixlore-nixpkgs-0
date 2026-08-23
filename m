From: "Derek Povah" <derek@derekpovah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/32] cliamp: build with same ldflags as project makefile
Date: Sun, 23 Aug 2026 03:13:18 +0000
Message-ID: <555599.patch.ef24f9ac38a2@nixpkgs.nixlore.dev>
In-Reply-To: <555599@nixpkgs.nixlore.dev>
References: <555599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555599/commits/ef24f9ac38a237970af2677e9b2b8ad3f87a876c
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliamp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
index 098fb0f49d9d..b28455730cdc 100644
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
 
   vendorHash = "sha256-WYyv0w5KFA15axb+NA9tClfc1H4Znj8kI2boR8XziXg=";
 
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
