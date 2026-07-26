From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] minimal-bootstrap/bash2: only create builder once
Date: Sun, 26 Jul 2026 21:16:12 +0000
Message-ID: <546067.patch.861dc2658397@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/861dc2658397e1f39bc405f5942dfdca11b7502d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/bash/2.nix        | 33 ++++++++++---------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
index 9b51f93799d4..bbf6fef6a6bf 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
@@ -80,6 +80,23 @@ kaem.runCommand "${pname}-${version}"
     ];
 
     passthru.runCommand =
+      let
+        bashBuilder = builtins.toFile "bash-builder.sh" ''
+          export CONFIG_SHELL=$SHELL
+
+          # Normalize the NIX_BUILD_CORES variable. The value might be 0, which
+          # means that we're supposed to try and auto-detect the number of
+          # available CPU cores at run-time. We don't have nproc to detect the
+          # number of available CPU cores so default to 1 if not set.
+          NIX_BUILD_CORES="''${NIX_BUILD_CORES:-1}"
+          if [ $NIX_BUILD_CORES -le 0 ]; then
+            NIX_BUILD_CORES=1
+          fi
+          export NIX_BUILD_CORES
+
+          bash -eux $buildCommandPath
+        '';
+      in
       name: env: buildCommand:
       derivationWithMeta (
         {
@@ -87,21 +104,7 @@ kaem.runCommand "${pname}-${version}"
           builder = "${bash_2_05}/bin/bash";
           args = [
             "-e"
-            (builtins.toFile "bash-builder.sh" ''
-              export CONFIG_SHELL=$SHELL
-
-              # Normalize the NIX_BUILD_CORES variable. The value might be 0, which
-              # means that we're supposed to try and auto-detect the number of
-              # available CPU cores at run-time. We don't have nproc to detect the
-              # number of available CPU cores so default to 1 if not set.
-              NIX_BUILD_CORES="''${NIX_BUILD_CORES:-1}"
-              if [ $NIX_BUILD_CORES -le 0 ]; then
-                NIX_BUILD_CORES=1
-              fi
-              export NIX_BUILD_CORES
-
-              bash -eux $buildCommandPath
-            '')
+            bashBuilder
           ];
           passAsFile = [ "buildCommand" ];
 
