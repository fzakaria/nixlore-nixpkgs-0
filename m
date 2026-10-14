From: "Yoshihiro Imai" <y.imai@aist.go.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.rocqnavi: switch build to dune
Date: Wed, 14 Oct 2026 03:07:34 +0000
Message-ID: <573861.patch.dfd4d3172dca@nixpkgs.nixlore.dev>
In-Reply-To: <573861@nixpkgs.nixlore.dev>
References: <573861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573861/commits/dfd4d3172dca36a9a9972631581272ff7f457ec9
X-GitHub-Login: yoshihiro503
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/rocqnavi/default.nix         | 86 +++++++++++--------
 1 file changed, 51 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/rocq-modules/rocqnavi/default.nix b/pkgs/development/rocq-modules/rocqnavi/default.nix
index ea2e62cadf47..63073373031f 100644
--- a/pkgs/development/rocq-modules/rocqnavi/default.nix
+++ b/pkgs/development/rocq-modules/rocqnavi/default.nix
@@ -6,42 +6,58 @@
 }:
 
 with lib;
-mkRocqDerivation {
-  pname = "rocqnavi";
-  owner = "affeldt-aist";
+let
+  minVersion = "0.6.0";
+  isNumericVersion = v: v != null && (builtins.match "[0-9]+\\.[0-9]+(\\.[0-9]+)?" v) != null;
+  isUnsupportedOldVersion = isNumericVersion version && versions.isLt minVersion version;
+in
+if isUnsupportedOldVersion then
+  throw ''
+    rocqnavi: version "${version}" is not supported by this Nix package.
+    rocqnavi < ${minVersion} used a Makefile-only layout that is no longer built here.
+    Use version >= ${minVersion}, or "master".
+  ''
+else
+  mkRocqDerivation {
+    pname = "rocqnavi";
+    owner = "affeldt-aist";
+    opam-name = "rocq-navi";
 
-  inherit version;
-  defaultVersion =
-    let
-      case = case: out: { inherit case out; };
-    in
-    with versions;
-    switch rocq-core.rocq-version [
-      (case (range "9.0" "9.3") "0.5.0")
-    ] null;
-  release = {
-    "0.5.0".hash = "sha256-pmK4gD5ccerjr2UVgwGIVbjH/RiXdYQq79/XFetiHZg=";
-  };
-  releaseRev = v: "rocqnavi." + v;
+    inherit version;
+    defaultVersion =
+      let
+        case = case: out: { inherit case out; };
+      in
+      with versions;
+      switch rocq-core.rocq-version [
+        (case (range "9.0" "9.3") "0.6.0")
+      ] null;
+    release = {
+      "0.6.0".hash = "sha256-Ahu54GDrY9NclLCv667S+fNC9xD0ZiZF0CmKgg7kziM=";
+    };
+    releaseRev = v: "rocqnavi." + v;
 
-  nativeBuildInputs =
-    let
-      ocamlpkgs = rocq-core.ocamlPackages;
-    in
-    [
-      ocamlpkgs.yojson
-      ocamlpkgs.dune-glob
-    ];
+    nativeBuildInputs =
+      let
+        ocamlpkgs = rocq-core.ocamlPackages;
+      in
+      [
+        ocamlpkgs.yojson
+        ocamlpkgs.dune-glob
+      ];
 
-  ## Does the package contain OCaml code?
-  mlPlugin = true;
-  buildPhase = "make";
-  preInstallPhase = "mkdir $(out)/bin";
-  installFlags = [ "BINDIR=$(out)/bin" ];
+    ## Does the package contain OCaml code?
+    mlPlugin = true;
+    useDune = true;
+    installPhase = ''
+      runHook preInstall
+      dune install --prefix=$out --libdir $OCAMLFIND_DESTDIR rocq-navi
+      runHook postInstall
+    '';
 
-  meta = {
-    description = "Rocqnavi: an HTML documentation generator for Rocq prover";
-    maintainers = with maintainers; [ cohencyril ];
-    license = licenses.gpl2;
-  };
-}
+    meta = {
+      description = "Rocqnavi: an HTML documentation generator for Rocq prover";
+      maintainers = with maintainers; [ cohencyril ];
+      license = licenses.gpl2;
+    };
+  }
