From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ocamlPackages.cborl: init at 0.1.0
Date: Mon, 24 Aug 2026 13:35:49 +0000
Message-ID: <556069.patch.0dd13a220385@nixpkgs.nixlore.dev>
In-Reply-To: <556069@nixpkgs.nixlore.dev>
References: <556069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556069/commits/0dd13a220385781b2c50ef8a88735923835fcf1a
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/cborl/default.nix           | 47 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/cborl/default.nix

diff --git a/pkgs/development/ocaml-modules/cborl/default.nix b/pkgs/development/ocaml-modules/cborl/default.nix
new file mode 100644
index 000000000000..685a18f1371e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cborl/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromCodeberg,
+  nix-update-script,
+  fmt,
+  zarith,
+  alcotest,
+  qcheck,
+  qcheck-alcotest,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "cborl";
+  version = "0.1.0";
+
+  minimalOCamlVersion = "4.14";
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "openEngiadina";
+    repo = "ocaml-cborl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MXSZgab1gMTyQKKi+odvM0yJQc2pa0Fw0p1fLJAefJU=";
+  };
+
+  propagatedBuildInputs = [
+    fmt
+    zarith
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    alcotest
+    qcheck
+    qcheck-alcotest
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Implementation of the Concise Binary Object Representation (CBOR) as specified by RFC 8949 for OCaml";
+    homepage = "https://codeberg.org/openengiadina/ocaml-cborl";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 49f6640ddccc..13acda7e4e5e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -251,6 +251,8 @@ let
 
         cbor = callPackage ../development/ocaml-modules/cbor { };
 
+        cborl = callPackage ../development/ocaml-modules/cborl { };
+
         cfstream = callPackage ../development/ocaml-modules/cfstream { };
 
         checkseum = callPackage ../development/ocaml-modules/checkseum { };
