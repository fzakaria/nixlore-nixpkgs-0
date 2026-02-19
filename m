From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] ocamlPackages.yocaml_unix: init at 3.0.0
Date: Thu, 19 Feb 2026 14:21:06 +0000
Message-ID: <492114.patch.90f1c230bafa@nixpkgs.nixlore.dev>
In-Reply-To: <492114@nixpkgs.nixlore.dev>
References: <492114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492114/commits/90f1c230bafa00fd8eacbd5dc77cf3899648f65a
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/yocaml/unix.nix | 37 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/yocaml/unix.nix

diff --git a/pkgs/development/ocaml-modules/yocaml/unix.nix b/pkgs/development/ocaml-modules/yocaml/unix.nix
new file mode 100644
index 000000000000..82e73d37910a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/yocaml/unix.nix
@@ -0,0 +1,37 @@
+{
+  buildDunePackage,
+  mdx,
+  httpcats,
+  yocaml,
+  yocaml_runtime,
+  logs,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "yocaml_unix";
+
+  inherit (yocaml)
+    version
+    src
+    ;
+
+  minimalOCamlVersion = "5.1.1";
+
+  propagatedBuildInputs = [
+    httpcats
+    yocaml
+    yocaml_runtime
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
+    description = "The Unix runtime for YOCaml";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 76e5989fe75a..25ce47137330 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2255,6 +2255,8 @@ let
 
         yocaml_runtime = callPackage ../development/ocaml-modules/yocaml/runtime.nix { };
 
+        yocaml_unix = callPackage ../development/ocaml-modules/yocaml/unix.nix { };
+
         yojson = callPackage ../development/ocaml-modules/yojson { };
 
         yojson_2 = yojson.overrideAttrs (_: {
