From: "Alexander Salas Bastidas" <a.salas@ieee.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] netlist2svg: init at 1.1.5
Date: Tue, 16 Jun 2026 05:16:56 +0000
Message-ID: <532190.patch.4643642a0f38@nixpkgs.nixlore.dev>
In-Reply-To: <532190@nixpkgs.nixlore.dev>
References: <532190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532190/commits/4643642a0f38897e69d0a93e7cd8135f6bd651e6
X-GitHub-Login: ajsb85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netlist2svg/package.nix | 57 +++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ne/netlist2svg/package.nix

diff --git a/pkgs/by-name/ne/netlist2svg/package.nix b/pkgs/by-name/ne/netlist2svg/package.nix
new file mode 100644
index 000000000000..75a271d4ce99
--- /dev/null
+++ b/pkgs/by-name/ne/netlist2svg/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  runCommandLocal,
+  netlist2svg,
+  yosys,
+}:
+
+buildNpmPackage rec {
+  pname = "netlist2svg";
+  version = "1.1.5";
+
+  src = fetchFromGitHub {
+    owner = "ajsb85";
+    repo = "netlist2svg";
+    tag = "v${version}";
+    hash = "sha256-/BH4XRDHf2k12LNBZci1yLDJ3ZFukIRZvLT1CrhLUc0=";
+  };
+
+  npmDepsHash = "sha256-dmK6SeiG+QgpA8IVZ6xiRoIRF1Zair3XeBOQCvjhwAE=";
+
+  dontNpmBuild = true;
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    node --trace-warnings test/test-all.js
+
+    runHook postCheck
+  '';
+
+  # An integration test: Synthesize a circuit from hdl and generate a diagram
+  passthru.tests.netlist2svg-yosys-integration-test =
+    runCommandLocal "netlist2svg-yosys-integration-test"
+      {
+        nativeBuildInputs = [
+          netlist2svg
+          yosys
+        ];
+      }
+      ''
+        yosys -p "prep -top helloworld -flatten; aigmap; write_json circuit.json" ${./test.v}
+        netlist2svg circuit.json -o circuit.svg
+        test -s circuit.svg
+        touch $out
+      '';
+
+  meta = {
+    description = "Draw SVG digital circuits schematics from yosys JSON netlists";
+    homepage = "https://github.com/ajsb85/netlist2svg";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
