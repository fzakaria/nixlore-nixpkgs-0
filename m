From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] ocamlPackages.yocaml_jingoo: init at 3.0.0
Date: Thu, 19 Feb 2026 14:21:11 +0000
Message-ID: <492114.patch.19ae2fa01876@nixpkgs.nixlore.dev>
In-Reply-To: <492114@nixpkgs.nixlore.dev>
References: <492114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492114/commits/19ae2fa01876f7e556a3ce87d33ffb2ce7102165
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/yocaml/jingoo.nix           | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/yocaml/jingoo.nix

diff --git a/pkgs/development/ocaml-modules/yocaml/jingoo.nix b/pkgs/development/ocaml-modules/yocaml/jingoo.nix
new file mode 100644
index 000000000000..3f1d3c6c053f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/yocaml/jingoo.nix
@@ -0,0 +1,35 @@
+{
+  buildDunePackage,
+  mdx,
+  yocaml,
+  jingoo,
+  logs,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "yocaml_jingoo";
+
+  inherit (yocaml)
+    version
+    src
+    ;
+
+  minimalOCamlVersion = "5.1.1";
+
+  propagatedBuildInputs = [
+    yocaml
+    jingoo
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
+    description = "Yocaml plugin for using Jingoo as a template language";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f6852120459e..dd80d62d2852 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2255,6 +2255,8 @@ let
 
         yocaml_cmarkit = callPackage ../development/ocaml-modules/yocaml/cmarkit.nix { };
 
+        yocaml_jingoo = callPackage ../development/ocaml-modules/yocaml/jingoo.nix { };
+
         yocaml_otoml = callPackage ../development/ocaml-modules/yocaml/otoml.nix { };
 
         yocaml_runtime = callPackage ../development/ocaml-modules/yocaml/runtime.nix { };
