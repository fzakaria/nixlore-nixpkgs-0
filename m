From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghr-cli: do version check
Date: Tue, 30 Jun 2026 13:25:59 +0000
Message-ID: <537064.patch.d697e418f519@nixpkgs.nixlore.dev>
In-Reply-To: <537064@nixpkgs.nixlore.dev>
References: <537064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537064/commits/d697e418f5196313deefb47b07e064278015fabc
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghr-cli/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gh/ghr-cli/package.nix b/pkgs/by-name/gh/ghr-cli/package.nix
index e66d4997aa64..1b5c81832a3f 100644
--- a/pkgs/by-name/gh/ghr-cli/package.nix
+++ b/pkgs/by-name/gh/ghr-cli/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   gitMinimal,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,6 +28,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gitMinimal
   ];
 
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   meta = {
     description = "Fast terminal workspace for staying on top of GitHub";
     homepage = "https://catcoding.me/ghr/";
