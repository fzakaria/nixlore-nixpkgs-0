From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] nixos-vars: Attempt to use closureInfo
Date: Wed, 29 Jul 2026 18:51:43 +0000
Message-ID: <547171.patch.59a52d904b5f@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/59a52d904b5f1274ae57824ef4fca49fdcfdbcdf
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 .../by-name/ni/nixos-vars/tests/basic-generators/test.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
index d55be827d5f4..0f8f926d8d06 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/test.nix
@@ -20,7 +20,13 @@ pkgs.testers.runNixOSTest {
     ];
 
     system.extraDependencies = [
-      pkgs.coreutils
+      (pkgs.closureInfo {
+        rootPaths = [
+          pkgs.coreutils
+          pkgs.python3
+          pkgs.cowsay
+        ];
+      })
     ];
   };
 
