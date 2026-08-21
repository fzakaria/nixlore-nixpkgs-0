From: "Amelia Dobis" <amelia.dobis@princeton.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added firrtl2 package
Date: Fri, 21 Aug 2026 15:39:38 +0000
Message-ID: <555107.patch.45bd146eb451@nixpkgs.nixlore.dev>
In-Reply-To: <555107@nixpkgs.nixlore.dev>
References: <555107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555107/commits/45bd146eb45116b390ccdbf2c3bb2b044e050e5b
X-GitHub-Login: dobios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firrtl2/package.nix | 71 +++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/fi/firrtl2/package.nix

diff --git a/pkgs/by-name/fi/firrtl2/package.nix b/pkgs/by-name/fi/firrtl2/package.nix
new file mode 100644
index 000000000000..3ec9c5a08e2d
--- /dev/null
+++ b/pkgs/by-name/fi/firrtl2/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  jre,
+  setJavaClassPath,
+  coursier,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "firrtl2";
+  version = "6.0.0";
+  scalaVersion = "2.13"; # pin, for determinism
+
+  deps = stdenv.mkDerivation {
+    pname = "${pname}-deps";
+    inherit version;
+    nativeBuildInputs = [ coursier ];
+    buildCommand = ''
+      export COURSIER_CACHE=$(pwd)
+      cs fetch edu.berkeley.cs:${pname}_${scalaVersion}:${version} > deps
+      mkdir -p $out/share/java
+      cp $(< deps) $out/share/java
+    '';
+    outputHashMode = "recursive";
+    outputHash = "sha256-gO//jEM+Gb+SktSbVnqGTUbDXgHucsEHQe0S+uWSHQ0=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    setJavaClassPath
+  ];
+  buildInputs = [ deps ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    makeWrapper ${jre}/bin/java $out/bin/${pname} \
+      --add-flags "-cp $CLASSPATH firrtl2.stage.FirrtlMain"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/firrtl2 --firrtl-source "${''
+      circuit test:
+        module test:
+          input a: UInt<8>
+          input b: UInt<8>
+          output o: UInt
+          o <= add(a, not(b))
+    ''}" -o test.v
+    cat test.v
+    grep -qFe "module test" -e "endmodule" test.v
+  '';
+
+  meta = {
+    description = "Flexible Intermediate Representation for RTL";
+    mainProgram = "firrtl2";
+    longDescription = ''
+      Firrtl is an intermediate representation (IR) for digital circuits
+      designed as a platform for writing circuit-level transformations.
+    '';
+    homepage = "https://www.chisel-lang.org/firrtl/";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
