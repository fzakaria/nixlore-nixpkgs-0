From: "Max" <max@dyren.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: 1.147.0 -> 1.148.0
Date: Wed, 02 Dec 2026 09:05:05 +0000
Message-ID: <596509.patch.4d457a6ba840@nixpkgs.nixlore.dev>
In-Reply-To: <596509@nixpkgs.nixlore.dev>
References: <596509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596509/commits/4d457a6ba8404cb09dfecfe53f2c72b7731ce511
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Visual Studio Code from 1.147.0 to 1.148.0.

Updates hashes and version for vscode.

Changelog: https://code.visualstudio.com/updates/v1_148
(cherry picked from commit 94333b50ba12c3a8feef1fffedd81568ab691f76)
---
 pkgs/applications/editors/vscode/vscode.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 55ace7b93f9c..bae96ba0a48a 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -34,16 +34,16 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-b9ixRgDyqN24tIM9i/KI89xMNLKHjSxsP+x+FsgQI7w=";
-      aarch64-linux = "sha256-sTf1Oimh3r+fwwAngjVWhjIC+UwQ2STdcPLSNweVQS0=";
-      aarch64-darwin = "sha256-FJ2UT+tZmwdrSEBrF04cPNHVEOnWc4VHd6IKb0EWpZo=";
-      armv7l-linux = "sha256-xrGh+yP9KZqlzatEHekW5D3pSy+2rhw+SN1dFuVeNjU=";
+      x86_64-linux = "sha256-es2vAaHXonxVgoFW7D/b51uOCAkHD+zRDeAixJgqDxY=";
+      aarch64-linux = "sha256-+z3dvk6uNWHFDIrBO16ZuFgVuKPlPHIS0cjBFtDk6X4=";
+      aarch64-darwin = "sha256-Wm0R7Pi+1Fhg+BN5vFXRVR5WHDcHbLSrjixWKzAX4YM=";
+      armv7l-linux = "sha256-GkbCQqT/HY6FLEqiivVHtIKaO/FMXERc0AyqntzcUT8=";
     }
     .${system} or throwSystem;
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.147.0";
+  version = "1.148.0";
 
   # The update server (update.code.visualstudio.com) expects the version path
   # segment in X.Y.Z form, so we normalize X.Y to X.Y.0 (e.g. "1.110" → "1.110.0").
@@ -51,7 +51,7 @@ let
   downloadVersion = lib.versions.pad 3 version;
 
   # This is used for VS Code - Remote SSH test
-  rev = "8a14f0cc1b08d531eb83255ea3764ae22aa932b5";
+  rev = "661626d0e72f97806550790a98fb87116c9db825";
 in
 buildVscode {
   pname = "vscode" + lib.optionalString isInsiders "-insiders";
@@ -84,7 +84,7 @@ buildVscode {
     src = fetchurl {
       name = "vscode-server-${rev}.tar.gz";
       url = "https://update.code.visualstudio.com/commit:${rev}/server-linux-x64/stable";
-      hash = "sha256-xohNMK4Db/S35uyqI7WaS5r/oyBC4BjPYfynKOU3Znw=";
+      hash = "sha256-TR4qB1o1wXflg2JRlsfOGCcf4YpvE49r7FrXa0y07J4=";
     };
     stdenv = stdenvNoCC;
   };
