From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symposium: fix tests with system zstd
Date: Mon, 09 Nov 2026 23:20:25 +0000
Message-ID: <585773.patch.a9fd83a782ab@nixpkgs.nixlore.dev>
In-Reply-To: <585773@nixpkgs.nixlore.dev>
References: <585773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585773/commits/a9fd83a782abd4b50294cfe30d1886f44fd21a78
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/symposium/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sy/symposium/package.nix b/pkgs/by-name/sy/symposium/package.nix
index 15ded2ba0622..f22fb4d7f216 100644
--- a/pkgs/by-name/sy/symposium/package.nix
+++ b/pkgs/by-name/sy/symposium/package.nix
@@ -4,7 +4,9 @@
   fetchFromGitHub,
   gitMinimal,
   nix-update-script,
+  pkg-config,
   versionCheckHook,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -29,6 +31,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [
     gitMinimal
+    pkg-config
+  ];
+
+  checkInputs = [
+    zstd
   ];
 
   doInstallCheck = true;
