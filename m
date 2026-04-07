From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] nix-functional-tests: skip test broken by util-linux regression
Date: Tue, 07 Apr 2026 03:45:03 +0000
Message-ID: <507470.patch.64d65a80f2c8@nixpkgs.nixlore.dev>
In-Reply-To: <507470@nixpkgs.nixlore.dev>
References: <507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507470/commits/64d65a80f2c844edb3b22277c6ebe2a33c5cdf6d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix/modular/tests/functional/package.nix         | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/package-management/nix/modular/tests/functional/package.nix b/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
index 1cd52f7d5057..8907b4408078 100644
--- a/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
+++ b/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
@@ -15,7 +15,6 @@
   nix-store,
   nix-expr,
   nix-cli,
-  toml11,
 
   busybox-sandbox-shell ? null,
 
@@ -71,12 +70,11 @@ mkMesonDerivation (
         echo $PWD | grep tests/functional
       '';
 
-    # `toml11` upgrade causes these to fail in 2.32+: https://github.com/NixOS/nixpkgs/pull/442682
-    # Remove when that PR lands in master.
-    ${if lib.versionAtLeast (lib.versions.majorMinor version) "2.32" then "preCheck" else null} =
-      lib.optionalString (lib.versionOlder toml11.version "4.0") ''
-        rm -f ../lang/eval-fail-fromTOML-{over,under}flow*
-      '';
+    # Test contains invocation of `script` broken by util-linux regression:
+    # https://github.com/util-linux/util-linux/commit/70507ab9eaed10b8dd77b77d4ea25c11ee726bed
+    preCheck = assert util-linux.version == "2.42"; ''
+      echo "exit 77" > ../json.sh
+    '';
 
     mesonCheckFlags = [
       "--print-errorlogs"
