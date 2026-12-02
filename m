From: "Max" <max@dyren.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.148.0 -> 1.149.0
Date: Wed, 02 Dec 2026 12:25:23 +0000
Message-ID: <596581.patch.28138a79fdc8@nixpkgs.nixlore.dev>
In-Reply-To: <596581@nixpkgs.nixlore.dev>
References: <596581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596581/commits/28138a79fdc867c5e617aaed1454f038e649aecb
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Visual Studio Code from 1.148.0 to 1.149.0.

Updates hashes and version for vscode.

Changelog: https://code.visualstudio.com/updates/v1_149
---
 pkgs/applications/editors/vscode/vscode.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index ea45c44e2fd7..e6653e454f68 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -34,16 +34,16 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-es2vAaHXonxVgoFW7D/b51uOCAkHD+zRDeAixJgqDxY=";
-      aarch64-linux = "sha256-+z3dvk6uNWHFDIrBO16ZuFgVuKPlPHIS0cjBFtDk6X4=";
-      aarch64-darwin = "sha256-Wm0R7Pi+1Fhg+BN5vFXRVR5WHDcHbLSrjixWKzAX4YM=";
-      armv7l-linux = "sha256-GkbCQqT/HY6FLEqiivVHtIKaO/FMXERc0AyqntzcUT8=";
+      x86_64-linux = "sha256-8d7TcQT14SHUdSVlk79H3ohjrUBCN+jHEQ2O31ThnUY=";
+      aarch64-linux = "sha256-DPPtqhD3Z6hFSu8e37DAxznvU5TaRwIQpx3/jQL7IQo=";
+      aarch64-darwin = "sha256-XpPlUf77YObtonZrWn4E+Fa1ELudVammeDpKSD26Y7A=";
+      armv7l-linux = "sha256-haOwVFvl4qcYmh37oeO47ekOfelxB3lL7JRvsKkRMjI=";
     }
     .${system} or throwSystem;
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.148.0";
+  version = "1.149.0";
 
   # The update server (update.code.visualstudio.com) expects the version path
   # segment in X.Y.Z form, so we normalize X.Y to X.Y.0 (e.g. "1.110" → "1.110.0").
@@ -51,7 +51,7 @@ let
   downloadVersion = lib.versions.pad 3 version;
 
   # This is used for VS Code - Remote SSH test
-  rev = "661626d0e72f97806550790a98fb87116c9db825";
+  rev = "fd90a6deb021003d28f232fd2199a70348aa3d28";
   longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
 in
 buildVscode {
@@ -85,7 +85,7 @@ buildVscode {
     src = fetchurl {
       name = "vscode-server-${rev}.tar.gz";
       url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
-      hash = "sha256-TR4qB1o1wXflg2JRlsfOGCcf4YpvE49r7FrXa0y07J4=";
+      hash = "sha256-nVPnIyO3apIStrwP/06xZ6BDEurJiJWJx1RgYLMLzrw=";
     };
     stdenv = stdenvNoCC;
   };
