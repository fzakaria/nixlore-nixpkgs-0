From: "Max" <max@dyren.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.149.0 -> 1.150.0
Date: Wed, 09 Dec 2026 12:29:08 +0000
Message-ID: <599805.patch.e5fbfc4450e7@nixpkgs.nixlore.dev>
In-Reply-To: <599805@nixpkgs.nixlore.dev>
References: <599805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599805/commits/e5fbfc4450e70d1c3c7359bc707c20cf1a233348
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Visual Studio Code from 1.149.0 to 1.50.0.

Updates hashes and version for vscode.

Changelog: https://code.visualstudio.com/updates/v1_150
(cherry picked from commit 59423875ff61a4b6b08975e45a38a49cc6f2ebb9)
---
 pkgs/applications/editors/vscode/vscode.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 1eaa7f3537c2..4df4b3171083 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -35,17 +35,17 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-8d7TcQT14SHUdSVlk79H3ohjrUBCN+jHEQ2O31ThnUY=";
-      x86_64-darwin = "sha256-/Y7C8YgAtmdPDY1cWXJ6WA0/S24PcbhZF8allGmMVGE=";
-      aarch64-linux = "sha256-DPPtqhD3Z6hFSu8e37DAxznvU5TaRwIQpx3/jQL7IQo=";
-      aarch64-darwin = "sha256-XpPlUf77YObtonZrWn4E+Fa1ELudVammeDpKSD26Y7A=";
-      armv7l-linux = "sha256-haOwVFvl4qcYmh37oeO47ekOfelxB3lL7JRvsKkRMjI=";
+      x86_64-linux = "sha256-7smy/vfyAuqWTCn0rSegkl9ZgOS5kyIHplVc2HVmEQU=";
+      x86_64-darwin = "sha256-q55P/xucIRaXtBfANBl/kpweoFOVkZ2/BudrlzCiBmk=";
+      aarch64-linux = "sha256-Wro8LRO+NwDwtp4zRo1jub6OzNHiO1t9TcsxYjibGFg=";
+      aarch64-darwin = "sha256-MakN3v5oqV62Fkqm406fy/Vlyg/VAPkTX8hWKf8aijM=";
+      armv7l-linux = "sha256-JEiDAL4bAFehxjGnOZHg2q3yqHKud/Xk3R2hJPzP62U=";
     }
     .${system} or throwSystem;
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.149.0";
+  version = "1.150.0";
 
   # The update server (update.code.visualstudio.com) expects the version path
   # segment in X.Y.Z form, so we normalize X.Y to X.Y.0 (e.g. "1.110" → "1.110.0").
@@ -53,7 +53,7 @@ let
   downloadVersion = lib.versions.pad 3 version;
 
   # This is used for VS Code - Remote SSH test
-  rev = "fd90a6deb021003d28f232fd2199a70348aa3d28";
+  rev = "c1c08d4bc39acf595a956a93846b9cd257d466af";
 in
 buildVscode {
   pname = "vscode" + lib.optionalString isInsiders "-insiders";
@@ -86,7 +86,7 @@ buildVscode {
     src = fetchurl {
       name = "vscode-server-${rev}.tar.gz";
       url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
-      hash = "sha256-nVPnIyO3apIStrwP/06xZ6BDEurJiJWJx1RgYLMLzrw=";
+      hash = "sha256-6XgNoOUxh7dUkIUCw8ugGNmyVswk64bfYQeZxlnWaVo=";
     };
     stdenv = stdenvNoCC;
   };
