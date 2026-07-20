From: =?utf-8?q?Joa=CC=83o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: update nodeModulesPath condition for Darwin platform
Date: Mon, 20 Jul 2026 11:41:17 +0000
Message-ID: <543825.patch.750619081d40@nixpkgs.nixlore.dev>
In-Reply-To: <543825@nixpkgs.nixlore.dev>
References: <543825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543825/commits/750619081d40035777083eccea5ad1a8e86f9037
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

asar was restored upstream
https://github.com/microsoft/vscode/commit/913d5cccc1a0e97311521e7791033ce9d5c2ef2f
---
 pkgs/applications/editors/vscode/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 8414a86a0c25..559774394172 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -419,7 +419,7 @@ stdenv.mkDerivation (
         let
           nodeModulesPath =
             if stdenv.hostPlatform.isDarwin then
-              if lib.versionAtLeast vscodeVersion "1.94.0" then
+              if lib.versionAtLeast vscodeVersion "1.94.0" && !lib.versionAtLeast vscodeVersion "1.129.0" then
                 "Contents/Resources/app/node_modules"
               else
                 "Contents/Resources/app/node_modules.asar.unpacked"
