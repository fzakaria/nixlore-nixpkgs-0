From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] ocamlPackages.yocaml_otoml: init at 3.0.0
Date: Thu, 19 Feb 2026 14:21:07 +0000
Message-ID: <492114.patch.98d11f2bed32@nixpkgs.nixlore.dev>
In-Reply-To: <492114@nixpkgs.nixlore.dev>
References: <492114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492114/commits/98d11f2bed32299d143b5dda02d4e1c883f477df
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/yocaml/otoml.nix            | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/yocaml/otoml.nix

diff --git a/pkgs/development/ocaml-modules/yocaml/otoml.nix b/pkgs/development/ocaml-modules/yocaml/otoml.nix
new file mode 100644
index 000000000000..a35b12aa5b46
--- /dev/null
+++ b/pkgs/development/ocaml-modules/yocaml/otoml.nix
@@ -0,0 +1,35 @@
+{
+  buildDunePackage,
+  mdx,
+  yocaml,
+  otoml,
+  logs,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "yocaml_otoml";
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
+    otoml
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
+    description = "Plugin for describing metadata with TOML, based on the OTOML package";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 25ce47137330..87c5d84f9a39 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2253,6 +2253,8 @@ let
 
         yocaml = callPackage ../development/ocaml-modules/yocaml { };
 
+        yocaml_otoml = callPackage ../development/ocaml-modules/yocaml/otoml.nix { };
+
         yocaml_runtime = callPackage ../development/ocaml-modules/yocaml/runtime.nix { };
 
         yocaml_unix = callPackage ../development/ocaml-modules/yocaml/unix.nix { };
