From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] ocamlPackages.yocaml_mustache: init at 3.0.0
Date: Thu, 19 Feb 2026 14:21:12 +0000
Message-ID: <492114.patch.fa577d548878@nixpkgs.nixlore.dev>
In-Reply-To: <492114@nixpkgs.nixlore.dev>
References: <492114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492114/commits/fa577d54887848743573d2a310b1fe92a506863b
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/yocaml/mustache.nix         | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/yocaml/mustache.nix

diff --git a/pkgs/development/ocaml-modules/yocaml/mustache.nix b/pkgs/development/ocaml-modules/yocaml/mustache.nix
new file mode 100644
index 000000000000..a4b13e1143cb
--- /dev/null
+++ b/pkgs/development/ocaml-modules/yocaml/mustache.nix
@@ -0,0 +1,35 @@
+{
+  buildDunePackage,
+  mdx,
+  yocaml,
+  mustache,
+  logs,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "yocaml_mustache";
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
+    mustache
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
+    description = "Yocaml plugin for using Mustache as a template language";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index dd80d62d2852..a204d39d9aa9 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2257,6 +2257,8 @@ let
 
         yocaml_jingoo = callPackage ../development/ocaml-modules/yocaml/jingoo.nix { };
 
+        yocaml_mustache = callPackage ../development/ocaml-modules/yocaml/mustache.nix { };
+
         yocaml_otoml = callPackage ../development/ocaml-modules/yocaml/otoml.nix { };
 
         yocaml_runtime = callPackage ../development/ocaml-modules/yocaml/runtime.nix { };
