From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tldfinder: add versionCheckHook
Date: Sun, 23 Aug 2026 08:54:43 +0000
Message-ID: <555681.patch.5432058e6faf@nixpkgs.nixlore.dev>
In-Reply-To: <555681@nixpkgs.nixlore.dev>
References: <555681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555681/commits/5432058e6faf64e9917f8fdf006a95f6d753a3a0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tldfinder/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/tl/tldfinder/package.nix b/pkgs/by-name/tl/tldfinder/package.nix
index 232aacb52b59..42191a7d856a 100644
--- a/pkgs/by-name/tl/tldfinder/package.nix
+++ b/pkgs/by-name/tl/tldfinder/package.nix
@@ -4,11 +4,13 @@
   fetchFromGitHub,
   nix-update-script,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "tldfinder";
   version = "0.0.2";
+
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -22,6 +24,15 @@ buildGoModule (finalAttrs: {
 
   ldflags = [ "-s" ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  doInstallCheck = true;
+
+  versionCheckKeepEnvironment = [ "HOME" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
