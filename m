From: =?utf-8?q?Carlos_Tom=C3=A9_Corti=C3=B1as?= <carlos.tome.cortinas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Conditionally create symlink to agda-mode if present
Date: Fri, 17 Oct 2025 15:30:54 +0000
Message-ID: <452961.patch.55ac814fa917@nixpkgs.nixlore.dev>
In-Reply-To: <452961@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961/commits/55ac814fa917268b18cb19581d4c75dc4d023a52
X-GitHub-Login: carlostome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/agda/base.nix                  | 4 ++++
 nixos/tests/agda/override-with-backend.nix | 3 ++-
 pkgs/build-support/agda/default.nix        | 3 +++
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/agda/base.nix b/nixos/tests/agda/base.nix
index c730a05e3c45..f804abda6f62 100644
--- a/nixos/tests/agda/base.nix
+++ b/nixos/tests/agda/base.nix
@@ -24,6 +24,10 @@ in
     };
 
   testScript = ''
+    # agda and agda-mode are in path
+    machine.succeed("agda --version")
+    machine.succeed("agda-mode")
+
     # Minimal script that typechecks
     machine.succeed("touch TestEmpty.agda")
     machine.succeed("agda TestEmpty.agda")
diff --git a/nixos/tests/agda/override-with-backend.nix b/nixos/tests/agda/override-with-backend.nix
index 429aafd21ed3..bb64a473ee5d 100644
--- a/nixos/tests/agda/override-with-backend.nix
+++ b/nixos/tests/agda/override-with-backend.nix
@@ -47,8 +47,9 @@ in
     };
 
   testScript = ''
-    # agda executable is not present
+    # agda and agda-mode are not in path
     machine.fail("agda --version")
+    machine.fail("agda-mode")
     # backend is present
     text = machine.succeed("${mainProgram} --help")
     assert "${mainProgram}" in text
diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index b1036c968daf..72e1d8dbd124 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -71,6 +71,9 @@ let
         makeWrapper ${lib.getExe Agda} $out/bin/${Agda.meta.mainProgram} \
           ${lib.optionalString (ghc != null) ''--add-flags "--with-compiler=${ghc}/bin/ghc"''} \
           --add-flags "--library-file=${libraryFile}"
+        if [ -e ${lib.getExe' Agda "agda-mode"} ]; then
+          ln -s ${lib.getExe' Agda "agda-mode"} $out/bin/agda-mode
+        fi
       '';
 
   withPackages = arg: if isAttrs arg then withPackages' arg else withPackages' { pkgs = arg; };
