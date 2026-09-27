From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/62] naproche: unstable-2024-05-19 -> 20251110
Date: Sun, 27 Sep 2026 12:04:58 +0000
Message-ID: <567461.patch.673554af522c@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/673554af522c8de23d257fb3b586acbc1571e0da
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-ftlex-megaparsec-dependency.patch     | 13 +++
 pkgs/by-name/na/naproche/package.nix          | 95 +++++++++++++------
 2 files changed, 81 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/na/naproche/fix-ftlex-megaparsec-dependency.patch

diff --git a/pkgs/by-name/na/naproche/fix-ftlex-megaparsec-dependency.patch b/pkgs/by-name/na/naproche/fix-ftlex-megaparsec-dependency.patch
new file mode 100644
index 000000000000..2ac3309bcfd9
--- /dev/null
+++ b/pkgs/by-name/na/naproche/fix-ftlex-megaparsec-dependency.patch
@@ -0,0 +1,13 @@
+diff --git a/ftlex.cabal b/ftlex.cabal
+index d6e1a47..fada293 100644
+--- a/ftlex.cabal
++++ b/ftlex.cabal
+@@ -42,7 +42,7 @@ library
+   build-depends:
+     base >= 4.17.2.1 && <= 4.19.1.0,
+     containers >= 0.6.7 && <= 0.6.8,
+-    megaparsec >= 9.5.0 && <= 9.6.1,
++    megaparsec >= 9.5.0,
+     mtl == 2.3.1,
+     text >= 2.0.2 && <= 2.1.1,
+     transformers >= 0.6 && <= 0.6.1.0,
diff --git a/pkgs/by-name/na/naproche/package.nix b/pkgs/by-name/na/naproche/package.nix
index 7e76fa3217ba..adad7e722e40 100644
--- a/pkgs/by-name/na/naproche/package.nix
+++ b/pkgs/by-name/na/naproche/package.nix
@@ -1,59 +1,100 @@
 {
   lib,
   fetchFromGitHub,
+  fetchFromCodeberg,
   haskellPackages,
   makeWrapper,
   eprover,
 }:
 
-with haskellPackages;
-mkDerivation {
-  pname = "Naproche-SAD";
-  version = "unstable-2024-05-19";
+let
+  ftlex = haskellPackages.mkDerivation rec {
+    pname = "ftlex";
+    version = "0.3.9";
+
+    jailbreak = true; # base <= 4.19.1
+
+    src = fetchFromCodeberg {
+      owner = "McEarl";
+      repo = "ftlex";
+      tag = "v${version}";
+      hash = "sha256-ApriPcOv/PPlPr8KFgPx+CgxbQnQmifABOxQvnGALFo=";
+    };
+
+    # Relax the dependency on megaparsec so we accept ghc967's version (2.7.0)
+    patches = [ ./fix-ftlex-megaparsec-dependency.patch ];
+
+    libraryHaskellDepends = (
+      with haskellPackages;
+      [
+        containers
+        megaparsec
+        mtl
+        text
+        transformers
+      ]
+    );
+
+    # tests generate a binary, which we don't have test cases for
+    doCheck = false;
+  };
+in
+haskellPackages.mkDerivation rec {
+  pname = "Naproche";
+  version = "20251110";
 
   src = fetchFromGitHub {
     owner = "naproche";
     repo = "naproche";
-    rev = "ccb35e6eeb31c82bdd8857d5f84deda296ed53ec";
-    hash = "sha256-pIRKjbSFP1q8ldMZXm0WSP0FJqy/lQslNQcoed/y9W0=";
+    tag = "naproche-${version}";
+    hash = "sha256-oF8vMaGMjve4xFdDKzndFErmOlNpX/d2LnaVT9sEAuA=";
   };
 
   isExecutable = true;
 
   buildTools = [
-    hpack
+    haskellPackages.hpack
     makeWrapper
   ];
-  executableHaskellDepends = [
-    base
-    array
-    bytestring
-    containers
-    ghc-prim
-    megaparsec
-    mtl
-    network
-    process
-    split
-    temporary
-    text
-    threads
-    time
-    transformers
-    uuid
-  ];
+
+  executableHaskellDepends = (
+    with haskellPackages;
+    [
+      array
+      bytestring
+      containers
+      ghc-prim
+      megaparsec
+      mtl
+      network
+      process
+      split
+      temporary
+      text
+      threads
+      time
+      transformers
+      uuid
+      extra
+      ftlex
+    ]
+  );
 
   prePatch = "hpack";
   doCheck = false; # Tests are broken in upstream
 
   postInstall = ''
-    wrapProgram $out/bin/Naproche-SAD \
+    wrapProgram $out/bin/Naproche \
       --set-default NAPROCHE_EPROVER ${eprover}/bin/eprover
   '';
 
+  passthru = {
+    inherit ftlex;
+  };
+
   homepage = "https://github.com/naproche/naproche#readme";
   description = "Write formal proofs in natural language and LaTeX";
   maintainers = with lib.maintainers; [ jvanbruegge ];
   license = lib.licenses.gpl3Only;
-  mainProgram = "Naproche-SAD";
+  mainProgram = "Naproche";
 }
