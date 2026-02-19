From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] ocamlPackages.yocaml_runtime: init at 3.0.0
Date: Thu, 19 Feb 2026 14:21:05 +0000
Message-ID: <492114.patch.1850d073cf93@nixpkgs.nixlore.dev>
In-Reply-To: <492114@nixpkgs.nixlore.dev>
References: <492114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492114/commits/1850d073cf934c77bfa21ea06952001da6e17a3e
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/yocaml/runtime.nix          | 37 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/yocaml/runtime.nix

diff --git a/pkgs/development/ocaml-modules/yocaml/runtime.nix b/pkgs/development/ocaml-modules/yocaml/runtime.nix
new file mode 100644
index 000000000000..5f32b419ea0e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/yocaml/runtime.nix
@@ -0,0 +1,37 @@
+{
+  buildDunePackage,
+  yocaml,
+  mdx,
+  fmt,
+  digestif,
+  logs,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "yocaml_runtime";
+  inherit (yocaml)
+    src
+    version
+    ;
+
+  minimalOCamlVersion = "5.1.1";
+
+  propagatedBuildInputs = [
+    digestif
+    fmt
+    logs
+    yocaml
+  ];
+
+  doCheck = true;
+  nativeCheckInputs = [
+    mdx.bin
+  ];
+  checkInputs = [
+    (mdx.override { inherit logs; })
+  ];
+
+  meta = yocaml.meta // {
+    description = "Tool for describing runtimes (using Logs and Digestif)";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index fca717894d0e..76e5989fe75a 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2253,6 +2253,8 @@ let
 
         yocaml = callPackage ../development/ocaml-modules/yocaml { };
 
+        yocaml_runtime = callPackage ../development/ocaml-modules/yocaml/runtime.nix { };
+
         yojson = callPackage ../development/ocaml-modules/yojson { };
 
         yojson_2 = yojson.overrideAttrs (_: {
