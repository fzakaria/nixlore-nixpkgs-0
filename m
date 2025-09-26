From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.oasis: throw if ocaml >= 5.0
Date: Fri, 26 Sep 2025 09:26:37 +0000
Message-ID: <446286.patch.a15b0255263d@nixpkgs.nixlore.dev>
In-Reply-To: <446286@nixpkgs.nixlore.dev>
References: <446286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446286/commits/a15b0255263d8c961156ae50dc9eb178daf121dc
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/ocaml/oasis/default.nix | 103 +++++++++---------
 1 file changed, 53 insertions(+), 50 deletions(-)

diff --git a/pkgs/development/tools/ocaml/oasis/default.nix b/pkgs/development/tools/ocaml/oasis/default.nix
index 4d3536ad6524..38a11db77626 100644
--- a/pkgs/development/tools/ocaml/oasis/default.nix
+++ b/pkgs/development/tools/ocaml/oasis/default.nix
@@ -9,54 +9,57 @@
   ocamlify,
 }:
 
-stdenv.mkDerivation {
-  version = "0.4.11";
-  pname = "ocaml-oasis";
-
-  src = fetchurl {
-    url = "https://download.ocamlcore.org/oasis/oasis/0.4.11/oasis-0.4.11.tar.gz";
-    hash = "sha256-GLc97vTtbpqDM38ks7vi3tZSaLP/cwn8wA0l5X4dwS4=";
-  };
-
-  createFindlibDestdir = true;
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    ocaml
-    findlib
-    ocamlbuild
-    ocamlmod
-    ocamlify
-  ];
-
-  buildInputs = [ ocamlbuild ];
-
-  configurePhase = ''
-    runHook preConfigure
-    ocaml setup.ml -configure --prefix $out
-    runHook postConfigure
-  '';
-  buildPhase = ''
-    runHook preBuild
-    ocaml setup.ml -build
-    runHook postBuild
-  '';
-  installPhase = ''
-    runHook preInstall
-    ocaml setup.ml -install
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Configure, build and install system for OCaml projects";
-    homepage = "https://github.com/ocaml/oasis";
-    license = licenses.lgpl21;
-    maintainers = with maintainers; [
-      vbgl
-      maggesi
+lib.throwIf (lib.versionAtLeast ocaml.version "5.0") "oasis is not available for OCaml ≥ 5.0"
+
+  stdenv.mkDerivation
+  {
+    version = "0.4.11";
+    pname = "ocaml-oasis";
+
+    src = fetchurl {
+      url = "https://download.ocamlcore.org/oasis/oasis/0.4.11/oasis-0.4.11.tar.gz";
+      hash = "sha256-GLc97vTtbpqDM38ks7vi3tZSaLP/cwn8wA0l5X4dwS4=";
+    };
+
+    createFindlibDestdir = true;
+
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      ocaml
+      findlib
+      ocamlbuild
+      ocamlmod
+      ocamlify
     ];
-    mainProgram = "oasis";
-    inherit (ocaml.meta) platforms;
-  };
-}
+
+    buildInputs = [ ocamlbuild ];
+
+    configurePhase = ''
+      runHook preConfigure
+      ocaml setup.ml -configure --prefix $out
+      runHook postConfigure
+    '';
+    buildPhase = ''
+      runHook preBuild
+      ocaml setup.ml -build
+      runHook postBuild
+    '';
+    installPhase = ''
+      runHook preInstall
+      ocaml setup.ml -install
+      runHook postInstall
+    '';
+
+    meta = with lib; {
+      description = "Configure, build and install system for OCaml projects";
+      homepage = "https://github.com/ocaml/oasis";
+      license = licenses.lgpl21;
+      maintainers = with maintainers; [
+        vbgl
+        maggesi
+      ];
+      mainProgram = "oasis";
+      inherit (ocaml.meta) platforms;
+    };
+  }
