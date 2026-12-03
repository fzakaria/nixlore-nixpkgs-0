From: "Max" <max@dyren.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.148.0 -> 1.149.0
Date: Thu, 03 Dec 2026 15:42:37 +0000
Message-ID: <597092.patch.d87617ebe531@nixpkgs.nixlore.dev>
In-Reply-To: <597092@nixpkgs.nixlore.dev>
References: <597092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597092/commits/d87617ebe531a808aa177241fc36d454710f0025
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Visual Studio Code from 1.148.0 to 1.149.0.

Updates hashes and version for vscode.

Changelog: https://code.visualstudio.com/updates/v1_149
(cherry picked from commit 28138a79fdc867c5e617aaed1454f038e649aecb)
---
 pkgs/applications/editors/vscode/vscode.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index b6a62aaf3f23..1eaa7f3537c2 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -35,17 +35,17 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-y9t73j01jHKXzx2datwW37HQF5UB+ywVLfSFk+OeNgA=";
-      x86_64-darwin = "sha256-dLHe7x4zzBRNkT1gwOmM72seKcHymT2QXDtYV2+hIgI=";
-      aarch64-linux = "sha256-meUDMH/JVpoJ5G3TmgtByNE696BwHu48bsglV2O/I/w=";
-      aarch64-darwin = "sha256-bo0n7gxajyqjxD43NAfuzRHCcMP+f0YQDvaCqsFLtkg=";
-      armv7l-linux = "sha256-pwDETmrWmN9YHinwu+GRRlGibMARyEf7i0ayz9ybVVs=";
+      x86_64-linux = "sha256-8d7TcQT14SHUdSVlk79H3ohjrUBCN+jHEQ2O31ThnUY=";
+      x86_64-darwin = "sha256-/Y7C8YgAtmdPDY1cWXJ6WA0/S24PcbhZF8allGmMVGE=";
+      aarch64-linux = "sha256-DPPtqhD3Z6hFSu8e37DAxznvU5TaRwIQpx3/jQL7IQo=";
+      aarch64-darwin = "sha256-XpPlUf77YObtonZrWn4E+Fa1ELudVammeDpKSD26Y7A=";
+      armv7l-linux = "sha256-haOwVFvl4qcYmh37oeO47ekOfelxB3lL7JRvsKkRMjI=";
     }
     .${system} or throwSystem;
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.146.0";
+  version = "1.149.0";
 
   # The update server (update.code.visualstudio.com) expects the version path
   # segment in X.Y.Z form, so we normalize X.Y to X.Y.0 (e.g. "1.110" → "1.110.0").
@@ -53,7 +53,7 @@ let
   downloadVersion = lib.versions.pad 3 version;
 
   # This is used for VS Code - Remote SSH test
-  rev = "69047191fc427f2f92828279aae1d90d8eeda7ab";
+  rev = "fd90a6deb021003d28f232fd2199a70348aa3d28";
 in
 buildVscode {
   pname = "vscode" + lib.optionalString isInsiders "-insiders";
@@ -86,7 +86,7 @@ buildVscode {
     src = fetchurl {
       name = "vscode-server-${rev}.tar.gz";
       url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
-      hash = "sha256-bCfY80JvKcMhYJ9rSZoySSTKLxcLi7Cy34IV8R6E/ZE=";
+      hash = "sha256-nVPnIyO3apIStrwP/06xZ6BDEurJiJWJx1RgYLMLzrw=";
     };
     stdenv = stdenvNoCC;
   };
