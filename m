From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] ocamlPackages.yocaml_cmarkit: init at 3.0.0
Date: Thu, 19 Feb 2026 14:21:10 +0000
Message-ID: <492114.patch.1911457c654a@nixpkgs.nixlore.dev>
In-Reply-To: <492114@nixpkgs.nixlore.dev>
References: <492114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492114/commits/1911457c654ada1e1f07852e12f2e7f1c88869a2
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/yocaml/cmarkit.nix          | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/yocaml/cmarkit.nix

diff --git a/pkgs/development/ocaml-modules/yocaml/cmarkit.nix b/pkgs/development/ocaml-modules/yocaml/cmarkit.nix
new file mode 100644
index 000000000000..89e52e11ba2f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/yocaml/cmarkit.nix
@@ -0,0 +1,35 @@
+{
+  buildDunePackage,
+  mdx,
+  yocaml,
+  cmarkit,
+  logs,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "yocaml_cmarkit";
+
+  inherit (yocaml)
+    version
+    src
+    ;
+
+  minimalOCamlVersion = "5.1.1";
+
+  propagatedBuildInputs = [
+    cmarkit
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
+    description = "Yocaml plugin for using Markdown (via Cmarkit package) as a Markup language";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 29fa89508cbd..f6852120459e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2253,6 +2253,8 @@ let
 
         yocaml = callPackage ../development/ocaml-modules/yocaml { };
 
+        yocaml_cmarkit = callPackage ../development/ocaml-modules/yocaml/cmarkit.nix { };
+
         yocaml_otoml = callPackage ../development/ocaml-modules/yocaml/otoml.nix { };
 
         yocaml_runtime = callPackage ../development/ocaml-modules/yocaml/runtime.nix { };
