From: "ricmaps" <ricardomapurungajunior@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellij: add webServerSupport option
Date: Fri, 06 Mar 2026 19:27:27 +0000
Message-ID: <497320.patch.7d0ac3fc53d1@nixpkgs.nixlore.dev>
In-Reply-To: <497320@nixpkgs.nixlore.dev>
References: <497320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497320/commits/7d0ac3fc53d1412c954725991307539d4b87dbe8
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ze/zellij/package.nix b/pkgs/by-name/ze/zellij/package.nix
index ce80c2fc802d..4196cd0aa85b 100644
--- a/pkgs/by-name/ze/zellij/package.nix
+++ b/pkgs/by-name/ze/zellij/package.nix
@@ -11,6 +11,7 @@
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
+  webServerSupport ? true,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -47,6 +48,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "plugins_from_target"
+  ]
+  ++ lib.optionals webServerSupport [ "web_server_capability" ];
+
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
   ];
