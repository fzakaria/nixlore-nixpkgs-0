From: "zapashcanon" <leo@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocp-browser: init at 1.4.0
Date: Wed, 01 Oct 2025 13:55:01 +0000
Message-ID: <447741.patch.7015408b3cec@nixpkgs.nixlore.dev>
In-Reply-To: <447741@nixpkgs.nixlore.dev>
References: <447741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447741/commits/7015408b3cec6ca320f4c7c90262500e1a8ea03c
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/ocp-browser/default.nix       | 43 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/tools/ocaml/ocp-browser/default.nix

diff --git a/pkgs/development/tools/ocaml/ocp-browser/default.nix b/pkgs/development/tools/ocaml/ocp-browser/default.nix
new file mode 100644
index 000000000000..f9b737814193
--- /dev/null
+++ b/pkgs/development/tools/ocaml/ocp-browser/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDunePackage,
+  cppo,
+  ocp-index,
+  cmdliner,
+  re,
+  lambda-term,
+  zed,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ocp-browser";
+  version = "1.4.0";
+
+  minimalOCamlVersion = "4.08";
+
+  src = fetchFromGitHub {
+    owner = "OCamlPro";
+    repo = "ocp-index";
+    tag = finalAttrs.version;
+    hash = "sha256-pv6aBJjRkibISpZEnlfyn72smcYEbZoPQoQH2p/JwH0=";
+  };
+
+  nativeBuildInputs = [ cppo ];
+  propagatedBuildInputs = [
+    cmdliner
+    lambda-term
+    ocp-index
+    re
+    zed
+  ];
+
+  meta = {
+    homepage = "https://github.com/OCamlPro/ocp-index";
+    description = "Console browser for the documentation of installed OCaml libraries";
+    changelog = "https://github.com/OCamlPro/ocp-index/raw/${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ redianthus ];
+    mainProgram = "ocp-browser";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 7145b4c80832..1c57b701471c 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1499,6 +1499,8 @@ let
 
         ocolor = callPackage ../development/ocaml-modules/ocolor { };
 
+        ocp-browser = callPackage ../development/tools/ocaml/ocp-browser { };
+
         ocp-build = callPackage ../development/tools/ocaml/ocp-build { };
 
         ocp-indent = callPackage ../development/tools/ocaml/ocp-indent { };
