From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tests.buildFHSEnv: limit to x86_64-linux
Date: Mon, 04 Aug 2025 09:04:14 +0000
Message-ID: <430864.patch.3326fcd696a0@nixpkgs.nixlore.dev>
In-Reply-To: <430864@nixpkgs.nixlore.dev>
References: <430864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430864/commits/3326fcd696a0e90f4d2376ec46c7b62d5f153338
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

downloads x86_64-linux only binary
---
 pkgs/test/buildFHSEnv/default.nix | 37 ++++++++++++++++++-------------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/test/buildFHSEnv/default.nix b/pkgs/test/buildFHSEnv/default.nix
index ac0494fefb26..4637b8ea2a22 100644
--- a/pkgs/test/buildFHSEnv/default.nix
+++ b/pkgs/test/buildFHSEnv/default.nix
@@ -47,21 +47,28 @@ let
       };
       find_lib-in-FHS = "${find_libFHSEnv}/bin/${find_libFHSEnv.name}";
     in
-    runCommand "FHS-lib-test" { } ''
-      echo original ldd output is:
-      ${ldd} ${sharedObject}
-      lddOutput="$(${ldd-in-FHS} ${sharedObject})"
-      echo ldd output inside FHS is:
-      echo "$lddOutput"
-      if echo $lddOutput | grep -q "not found"; then
-        echo "shared object could not find all dependencies in the FHS!"
-        echo The libraries below where found in the FHS:
-        ${find_lib-in-FHS}
-        exit 1
-      else
-        echo $lddOutput > $out
-      fi
-    '';
+    runCommand "FHS-lib-test"
+      {
+        meta = {
+          # Downloads an x86_64-linux only binary
+          platforms = [ "x86_64-linux" ];
+        };
+      }
+      ''
+        echo original ldd output is:
+        ${ldd} ${sharedObject}
+        lddOutput="$(${ldd-in-FHS} ${sharedObject})"
+        echo ldd output inside FHS is:
+        echo "$lddOutput"
+        if echo $lddOutput | grep -q "not found"; then
+          echo "shared object could not find all dependencies in the FHS!"
+          echo The libraries below where found in the FHS:
+          ${find_lib-in-FHS}
+          exit 1
+        else
+          echo $lddOutput > $out
+        fi
+      '';
 
 in
 {
