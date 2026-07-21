From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ramalama: wrap all deps when withPodman==false, except podman
Date: Tue, 21 Jul 2026 01:15:37 +0000
Message-ID: <544030.patch.ff3574c816ee@nixpkgs.nixlore.dev>
In-Reply-To: <544030@nixpkgs.nixlore.dev>
References: <544030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544030/commits/ff3574c816eefa896d6fd9172243771d21f38da5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the change, ramalama erroneously excluded all deps from
wrapProgram if withPodman was false. Now only podman inclusion in the
closure is controlled by withPodman argument; other deps are always
included.

(cherry picked from commit 328e46f2d512c281fa139e52981228793605120d)
---
 pkgs/by-name/ra/ramalama/package.nix | 30 ++++++++++++++--------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
index d3ca8cfaded3..af3af90d36c3 100644
--- a/pkgs/by-name/ra/ramalama/package.nix
+++ b/pkgs/by-name/ra/ramalama/package.nix
@@ -50,21 +50,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
     make docs
   '';
 
-  postInstall = lib.optionalString withPodman ''
-    wrapProgram $out/bin/ramalama \
-      --prefix PATH : ${
-        lib.makeBinPath (
-          [
-            llama-cpp-vulkan
-            podman
-          ]
-          ++ (with python3Packages; [
-            huggingface-hub
-            mlx-lm
-          ])
-        )
-      }
-  '';
+  postInstall =
+    let
+      binPackages = [
+        llama-cpp-vulkan
+      ]
+      ++ (with python3Packages; [
+        huggingface-hub
+        mlx-lm
+      ])
+      ++ lib.optional withPodman podman;
+    in
+    ''
+      wrapProgram $out/bin/ramalama \
+        --prefix PATH : ${lib.makeBinPath binPackages}
+    '';
 
   pythonImportsCheck = [
     "ramalama"
