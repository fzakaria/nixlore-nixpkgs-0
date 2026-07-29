From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] nixos-vars: Make the test pass
Date: Wed, 29 Jul 2026 18:51:46 +0000
Message-ID: <547171.patch.cf9d4b4fa492@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/cf9d4b4fa49276b9f476b1fe8e68d86abe3f61f7
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 .../tests/basic-generators/config/config1.nix      | 10 +++++++---
 .../tests/basic-generators/config/config2.nix      | 14 +++++++++++---
 2 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
index eb2ec081e6b6..b55bf25943d0 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config1.nix
@@ -23,9 +23,13 @@
         pkgs:
         pkgs.writeScript "gen-derived" ''
           #!/bin/sh
-          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
-          cat $in/example/example \
-             > $out/derived
+          export PATH="${
+            lib.makeBinPath [
+              pkgs.coreutils
+              pkgs.cowsay
+            ]
+          }"
+          cat $in/example/example | cowsay > $out/derived
         '';
     };
   };
diff --git a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
index 81a9409af07d..e54039be4469 100644
--- a/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
+++ b/pkgs/by-name/ni/nixos-vars/tests/basic-generators/config/config2.nix
@@ -1,3 +1,4 @@
+{ lib, ... }:
 {
   imports = [ ./backend.nix ];
 
@@ -11,7 +12,8 @@
         pkgs:
         pkgs.writeScript "gen-example" ''
           #!/bin/sh
-          echo "Hewwo $(${pkgs.coreutils}/bin/cat "$prompts/example")!!" > $out/example
+          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+          echo "Hewwo $(cat "$prompts/example")!!" > $out/example
         '';
     };
 
@@ -22,8 +24,14 @@
         pkgs:
         pkgs.writeScript "gen-derived" ''
           #!/bin/sh
-          ${pkgs.coreutils}/bin/cat $in/example/example \
-             > $out/derived2
+          export PATH="${
+            lib.makeBinPath [
+              pkgs.coreutils
+              pkgs.cowsay
+            ]
+          }"
+
+          cat $in/example/example | cowsay > $out/derived2
         '';
     };
   };
