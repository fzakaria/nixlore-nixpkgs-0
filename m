From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xq: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 07:34:33 +0000
Message-ID: <584850.patch.d50b11b9a828@nixpkgs.nixlore.dev>
In-Reply-To: <584850@nixpkgs.nixlore.dev>
References: <584850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584850/commits/d50b11b9a828d0a80489a0e44e2ca5c2a3bd42ef
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/xq/xq/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/xq/xq/package.nix b/pkgs/by-name/xq/xq/package.nix
index ca5b771d6e9c..f3c2030c2122 100644
--- a/pkgs/by-name/xq/xq/package.nix
+++ b/pkgs/by-name/xq/xq/package.nix
@@ -2,12 +2,17 @@
   lib,
   rustPlatform,
   fetchCrate,
+  pkg-config,
+  oniguruma,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xq";
   version = "0.5.0";
 
+  __structuredAttrs = true;
+
   src = fetchCrate {
     inherit (finalAttrs) pname version;
     hash = "sha256-kgOwTQ+t5dhhb+MrilBZ5E7Ge3U6dllUpJ2I1fCX+jc=";
@@ -15,9 +20,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-xQ650Yx+lk+UKIHrad48eWUB/TUHeutL6tSrYwV0Eeg=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ oniguruma ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Pure rust implementation of jq";
     homepage = "https://github.com/MiSawa/xq";
+    changelog = "https://github.com/MiSawa/xq/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ matthewcroughan ];
     mainProgram = "xq";
