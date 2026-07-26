From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] minimal-bootstrap/bash2: do less work with PATH
Date: Sun, 26 Jul 2026 21:16:13 +0000
Message-ID: <546067.patch.179159b2cd99@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/179159b2cd99eb509ed4f1885ee5b85fb166fce1
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/bash/2.nix        | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
index bbf6fef6a6bf..2befec377569 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
@@ -96,6 +96,13 @@ kaem.runCommand "${pname}-${version}"
 
           bash -eux $buildCommandPath
         '';
+        defaultBuildInputs = [
+          bash_2_05
+          coreutils
+          # provides untar, ungz, and unbz2
+          mescc-tools-extra
+        ];
+        defaultBinPath = lib.makeBinPath defaultBuildInputs;
       in
       name: env: buildCommand:
       derivationWithMeta (
@@ -109,15 +116,11 @@ kaem.runCommand "${pname}-${version}"
           passAsFile = [ "buildCommand" ];
 
           SHELL = "${bash_2_05}/bin/bash";
-          PATH = lib.makeBinPath (
-            (env.nativeBuildInputs or [ ])
-            ++ [
-              bash_2_05
-              coreutils
-              # provides untar, ungz, and unbz2
-              mescc-tools-extra
-            ]
-          );
+          PATH =
+            if !env ? nativeBuildInputs then
+              defaultBinPath
+            else
+              lib.makeBinPath (env.nativeBuildInputs ++ defaultBuildInputs);
         }
         // (removeAttrs env [ "nativeBuildInputs" ])
       );
