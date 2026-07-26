From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] minimal-bootstrap/kaem: store default build inputs in higher scope
Date: Sun, 26 Jul 2026 21:16:07 +0000
Message-ID: <546067.patch.9d4e7827a776@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/9d4e7827a77692d4104057f2a1ec76e1c84081e0
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../stage0-posix/kaem/default.nix                | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
index 77647dd418ad..d3d5fdee98a7 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
@@ -29,6 +29,13 @@ derivationWithMeta {
   PATH = lib.makeBinPath [ mescc-tools-extra ];
 
   passthru.runCommand =
+    let
+      defaultBuildInputs = [
+        kaem
+        mescc-tools
+        mescc-tools-extra
+      ];
+    in
     name: env: buildCommand:
     derivationWithMeta (
       {
@@ -42,14 +49,7 @@ derivationWithMeta {
           (writeText "${name}-builder" buildCommand)
         ];
 
-        PATH = lib.makeBinPath (
-          (env.nativeBuildInputs or [ ])
-          ++ [
-            kaem
-            mescc-tools
-            mescc-tools-extra
-          ]
-        );
+        PATH = lib.makeBinPath ((env.nativeBuildInputs or [ ]) ++ defaultBuildInputs);
       }
       // (removeAttrs env [ "nativeBuildInputs" ])
     );
