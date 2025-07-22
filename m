From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackages.melange-json-native: init at 2.0.0
Date: Tue, 22 Jul 2025 15:46:51 +0000
Message-ID: <427482.patch.e8c990c4ca62@nixpkgs.nixlore.dev>
In-Reply-To: <427482@nixpkgs.nixlore.dev>
References: <427482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427482/commits/e8c990c4ca624d80cfee19a51afe8f1cd525b9ac
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/melange-json/native.nix     | 20 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/melange-json/native.nix

diff --git a/pkgs/development/ocaml-modules/melange-json/native.nix b/pkgs/development/ocaml-modules/melange-json/native.nix
new file mode 100644
index 000000000000..630f614e6edf
--- /dev/null
+++ b/pkgs/development/ocaml-modules/melange-json/native.nix
@@ -0,0 +1,20 @@
+{
+  buildDunePackage,
+  melange-json,
+  ppxlib,
+  yojson,
+}:
+
+buildDunePackage {
+  pname = "melange-json-native";
+  inherit (melange-json) version src;
+  minimalOCamlVersion = "4.12";
+  propagatedBuildInputs = [
+    ppxlib
+    yojson
+  ];
+  doCheck = false; # Fails due to missing "melange-jest", which in turn fails in command "npx jest"
+  meta = melange-json.meta // {
+    description = "Compositional JSON encode/decode PPX for OCaml";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 8c2a3770961d..3e62e9848142 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1144,6 +1144,7 @@ let
         melange = callPackage ../development/tools/ocaml/melange { };
 
         melange-json = callPackage ../development/ocaml-modules/melange-json { };
+        melange-json-native = callPackage ../development/ocaml-modules/melange-json/native.nix { };
 
         memprof-limits = callPackage ../development/ocaml-modules/memprof-limits { };
 
