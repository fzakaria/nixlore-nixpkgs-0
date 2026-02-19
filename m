From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] ocamlPackages.yocaml_eio: init at 3.0.0
Date: Thu, 19 Feb 2026 14:21:13 +0000
Message-ID: <492114.patch.9632e7e6f51b@nixpkgs.nixlore.dev>
In-Reply-To: <492114@nixpkgs.nixlore.dev>
References: <492114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492114/commits/9632e7e6f51b0c1fd7b263f8e5c7e4d422c670e0
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/yocaml/eio.nix | 43 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/yocaml/eio.nix

diff --git a/pkgs/development/ocaml-modules/yocaml/eio.nix b/pkgs/development/ocaml-modules/yocaml/eio.nix
new file mode 100644
index 000000000000..ab7ded440e71
--- /dev/null
+++ b/pkgs/development/ocaml-modules/yocaml/eio.nix
@@ -0,0 +1,43 @@
+{
+  buildDunePackage,
+  mdx,
+  yocaml,
+  yocaml_runtime,
+  eio,
+  eio_main,
+  cohttp-eio,
+  logs,
+  magic-mime,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "yocaml_eio";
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
+    yocaml_runtime
+    eio
+    eio_main
+    cohttp-eio
+    magic-mime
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
+    description = "The Eio runtime for YOCaml";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index a204d39d9aa9..d7e235c7d6b7 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2255,6 +2255,8 @@ let
 
         yocaml_cmarkit = callPackage ../development/ocaml-modules/yocaml/cmarkit.nix { };
 
+        yocaml_eio = callPackage ../development/ocaml-modules/yocaml/eio.nix { };
+
         yocaml_jingoo = callPackage ../development/ocaml-modules/yocaml/jingoo.nix { };
 
         yocaml_mustache = callPackage ../development/ocaml-modules/yocaml/mustache.nix { };
