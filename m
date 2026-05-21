From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vscode-extensions.ms-vscode.js-debug: remove double nodejs dependency
Date: Thu, 21 May 2026 10:10:05 +0000
Message-ID: <522606.patch.72029f9368fe@nixpkgs.nixlore.dev>
In-Reply-To: <522606@nixpkgs.nixlore.dev>
References: <522606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522606/commits/72029f9368fe5832b416d241e77b20c92229bf9a
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/ms-vscode.js-debug/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix
index 80544534894c..591be36c5c44 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   fetchNpmDeps,
-  nodejs,
   nodejs-slim,
   npmHooks,
   pkg-config,
@@ -38,7 +37,8 @@ let
       libsecret
     ];
     nativeBuildInputs = [
-      nodejs
+      nodejs-slim
+      nodejs-slim.npm
       nodejs-slim.python
       npmHooks.npmConfigHook
     ]
