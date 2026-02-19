From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] ocamlPackages.yocaml_syndication: init at 3.0.0
Date: Thu, 19 Feb 2026 14:21:09 +0000
Message-ID: <492114.patch.4648884eb7d1@nixpkgs.nixlore.dev>
In-Reply-To: <492114@nixpkgs.nixlore.dev>
References: <492114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492114/commits/4648884eb7d1e49c1aea7a9d54d46bcaf151e0c8
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/yocaml/syndication.nix      | 43 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/yocaml/syndication.nix

diff --git a/pkgs/development/ocaml-modules/yocaml/syndication.nix b/pkgs/development/ocaml-modules/yocaml/syndication.nix
new file mode 100644
index 000000000000..40aea463c789
--- /dev/null
+++ b/pkgs/development/ocaml-modules/yocaml/syndication.nix
@@ -0,0 +1,43 @@
+{
+  buildDunePackage,
+  mdx,
+  yocaml,
+  fmt,
+  alcotest,
+  ppx_expect,
+  qcheck,
+  qcheck-alcotest,
+  logs,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "yocaml_syndication";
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
+  ];
+
+  doCheck = true;
+  nativeCheckInputs = [
+    mdx.bin
+  ];
+  checkInputs = [
+    (mdx.override { inherit logs; })
+    fmt
+    alcotest
+    ppx_expect
+    qcheck
+    qcheck-alcotest
+  ];
+
+  meta = yocaml.meta // {
+    description = "Yocaml plugin for dealing with RSS and Atom feed";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index e9d9acc608a1..29fa89508cbd 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2257,6 +2257,8 @@ let
 
         yocaml_runtime = callPackage ../development/ocaml-modules/yocaml/runtime.nix { };
 
+        yocaml_syndication = callPackage ../development/ocaml-modules/yocaml/syndication.nix { };
+
         yocaml_unix = callPackage ../development/ocaml-modules/yocaml/unix.nix { };
 
         yocaml_yaml = callPackage ../development/ocaml-modules/yocaml/yaml.nix { };
