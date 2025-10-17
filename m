From: =?utf-8?q?Carlos_Tom=C3=A9_Corti=C3=B1as?= <carlos.tome.cortinas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Incorporate suggestions
Date: Fri, 17 Oct 2025 15:30:50 +0000
Message-ID: <452961.patch.5882fce49788@nixpkgs.nixlore.dev>
In-Reply-To: <452961@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961/commits/5882fce4978881a8cd15aa378b907d9e7e661139
X-GitHub-Login: carlostome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- land `HelloWorld.agda` and `TrivialBackend.hs` in files
- replace `runCommand` by `stdenvNoCC.mkDerivation`
- refactor asserts
---
 nixos/tests/agda/files/HelloWorld.agda     |  5 ++
 nixos/tests/agda/files/TrivialBackend.hs   |  6 +++
 nixos/tests/agda/override-with-backend.nix | 53 ++++++++++------------
 3 files changed, 34 insertions(+), 30 deletions(-)
 create mode 100644 nixos/tests/agda/files/HelloWorld.agda
 create mode 100644 nixos/tests/agda/files/TrivialBackend.hs

diff --git a/nixos/tests/agda/files/HelloWorld.agda b/nixos/tests/agda/files/HelloWorld.agda
new file mode 100644
index 000000000000..5cef59109c4b
--- /dev/null
+++ b/nixos/tests/agda/files/HelloWorld.agda
@@ -0,0 +1,5 @@
+{-# OPTIONS --guardedness #-}
+open import IO
+open import Level
+
+main = run {0ℓ} (putStrLn "Hello World!")
diff --git a/nixos/tests/agda/files/TrivialBackend.hs b/nixos/tests/agda/files/TrivialBackend.hs
new file mode 100644
index 000000000000..0a37115eb80f
--- /dev/null
+++ b/nixos/tests/agda/files/TrivialBackend.hs
@@ -0,0 +1,6 @@
+module Main where
+
+import Agda.Main ( runAgda )
+
+main :: IO ()
+main = runAgda []
diff --git a/nixos/tests/agda/override-with-backend.nix b/nixos/tests/agda/override-with-backend.nix
index 42845dd02b00..2bf9031a59ec 100644
--- a/nixos/tests/agda/override-with-backend.nix
+++ b/nixos/tests/agda/override-with-backend.nix
@@ -2,34 +2,25 @@
 let
   mainProgram = "agda-trivial-backend";
 
-  hello-world = pkgs.writeText "hello-world" ''
-    {-# OPTIONS --guardedness #-}
-    open import IO
-    open import Level
+  hello-world = ./files/HelloWorld.agda;
 
-    main = run {0ℓ} (putStrLn "Hello World!")
-  '';
-  agda-trivial-backend =
-    pkgs.runCommand "trivial-backend"
-      {
-        version = "${pkgs.haskellPackages.Agda.version}";
-        meta.mainProgram = "${mainProgram}";
-        buildInputs = [ (pkgs.haskellPackages.ghcWithPackages (pkgs: [ pkgs.Agda ])) ];
-      }
-      ''
-        cat << EOF > Main.hs
-        module Main where
-
-        import Agda.Main ( runAgda )
-
-        main :: IO ()
-        main = runAgda []
-        EOF
-
-        ghc Main.hs -o ${mainProgram}
-        mkdir -p $out/bin
-        cp ${mainProgram} $out/bin
-      '';
+  agda-trivial-backend = pkgs.stdenvNoCC.mkDerivation {
+    name = "trivial-backend";
+    meta = { inherit mainProgram; };
+    version = "${pkgs.haskellPackages.Agda.version}";
+    src = ./files/TrivialBackend.hs;
+    buildInputs = [
+      (pkgs.haskellPackages.ghcWithPackages (pkgs: [ pkgs.Agda ]))
+    ];
+    dontUnpack = true;
+    buildPhase = ''
+      ghc $src -o ${mainProgram}
+    '';
+    installPhase = ''
+      mkdir -p $out/bin
+      cp ${mainProgram} $out/bin
+    '';
+  };
 in
 {
   name = "agda-trivial-backend";
@@ -58,14 +49,16 @@ in
   testScript = ''
     # agda executable is not present
     machine.fail("agda --version")
+    # backend is present
+    text = machine.succeed("${mainProgram} --help")
+    assert "${mainProgram}" in text
     # Hello world
     machine.succeed(
         "cp ${hello-world} HelloWorld.agda"
     )
     machine.succeed("${mainProgram} -l standard-library -i . -c HelloWorld.agda")
     # Check execution
-    assert "Hello World!" in machine.succeed(
-        "./HelloWorld"
-    ), "HelloWorld does not run properly"
+    text = machine.succeed("./HelloWorld")
+    assert "Hello World!" in text, f"HelloWorld does not run properly: output was {text}"
   '';
 }
