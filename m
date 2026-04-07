From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] nix-functional-tests: nixfmt
Date: Tue, 07 Apr 2026 03:45:05 +0000
Message-ID: <507470.patch.a585d9e2d3f2@nixpkgs.nixlore.dev>
In-Reply-To: <507470@nixpkgs.nixlore.dev>
References: <507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507470/commits/a585d9e2d3f2a3626f8ff251f6be9e884abb0582
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix/modular/tests/functional/package.nix              | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/modular/tests/functional/package.nix b/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
index 8907b4408078..64db0d629795 100644
--- a/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
+++ b/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
@@ -72,9 +72,11 @@ mkMesonDerivation (
 
     # Test contains invocation of `script` broken by util-linux regression:
     # https://github.com/util-linux/util-linux/commit/70507ab9eaed10b8dd77b77d4ea25c11ee726bed
-    preCheck = assert util-linux.version == "2.42"; ''
-      echo "exit 77" > ../json.sh
-    '';
+    preCheck =
+      assert util-linux.version == "2.42";
+      ''
+        echo "exit 77" > ../json.sh
+      '';
 
     mesonCheckFlags = [
       "--print-errorlogs"
