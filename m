From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] ocamlPackages.yocaml: init at 3.0.0
Date: Thu, 19 Feb 2026 14:21:04 +0000
Message-ID: <492114.patch.eb8d232d92ca@nixpkgs.nixlore.dev>
In-Reply-To: <492114@nixpkgs.nixlore.dev>
References: <492114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492114/commits/eb8d232d92ca205f928288425b6d2c7bcfea2ace
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/yocaml/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/yocaml/default.nix

diff --git a/pkgs/development/ocaml-modules/yocaml/default.nix b/pkgs/development/ocaml-modules/yocaml/default.nix
new file mode 100644
index 000000000000..b8c738ece300
--- /dev/null
+++ b/pkgs/development/ocaml-modules/yocaml/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+  logs,
+  fmt,
+  alcotest,
+  qcheck,
+  qcheck-alcotest,
+  ppx_expect,
+  mdx,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "yocaml";
+  version = "3.0.0";
+
+  minimalOCamlVersion = "5.1.1";
+
+  src = fetchurl {
+    url = "https://github.com/xhtmlboi/yocaml/releases/download/v${finalAttrs.version}/yocaml-${finalAttrs.version}.tbz";
+    hash = "sha256-xSN8XzRfdsgp/Z9OxfzQUFHm9DcrJOz3mKSMJknOmg4=";
+  };
+
+  propagatedBuildInputs = [
+    logs
+  ];
+
+  doCheck = true;
+  nativeCheckInputs = [
+    mdx.bin
+  ];
+  checkInputs = [
+    alcotest
+    fmt
+    (mdx.override { inherit logs; })
+    ppx_expect
+    qcheck-alcotest
+    qcheck
+  ];
+
+  meta = {
+    homepage = "https://github.com/xhtmlboi/yocaml";
+    description = "Framework for creating static site generators";
+    changelog = "https://github.com/xhtmlboi/yocaml/blob/main/CHANGES.md";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ rpqt ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0247134879da..fca717894d0e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2251,6 +2251,8 @@ let
 
         yaml-sexp = callPackage ../development/ocaml-modules/yaml/yaml-sexp.nix { };
 
+        yocaml = callPackage ../development/ocaml-modules/yocaml { };
+
         yojson = callPackage ../development/ocaml-modules/yojson { };
 
         yojson_2 = yojson.overrideAttrs (_: {
