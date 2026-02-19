From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] ocamlPackages.yocaml_yaml: init at 3.0.0
Date: Thu, 19 Feb 2026 14:21:08 +0000
Message-ID: <492114.patch.22110bcc9e78@nixpkgs.nixlore.dev>
In-Reply-To: <492114@nixpkgs.nixlore.dev>
References: <492114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492114/commits/22110bcc9e788b667abea5d583547d1755a4fa98
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/yocaml/yaml.nix | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/yocaml/yaml.nix

diff --git a/pkgs/development/ocaml-modules/yocaml/yaml.nix b/pkgs/development/ocaml-modules/yocaml/yaml.nix
new file mode 100644
index 000000000000..cebdad8d2b91
--- /dev/null
+++ b/pkgs/development/ocaml-modules/yocaml/yaml.nix
@@ -0,0 +1,35 @@
+{
+  buildDunePackage,
+  mdx,
+  yocaml,
+  yaml,
+  logs,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "yocaml_yaml";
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
+    yaml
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
+    description = "Yocaml plugin for dealing with Yaml as metadata provider";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 87c5d84f9a39..e9d9acc608a1 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2259,6 +2259,8 @@ let
 
         yocaml_unix = callPackage ../development/ocaml-modules/yocaml/unix.nix { };
 
+        yocaml_yaml = callPackage ../development/ocaml-modules/yocaml/yaml.nix { };
+
         yojson = callPackage ../development/ocaml-modules/yojson { };
 
         yojson_2 = yojson.overrideAttrs (_: {
