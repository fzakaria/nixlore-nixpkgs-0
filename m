From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.typegist: init at 0.0.0
Date: Thu, 03 Sep 2026 01:23:04 +0000
Message-ID: <559346.patch.0fda9d56b18c@nixpkgs.nixlore.dev>
In-Reply-To: <559346@nixpkgs.nixlore.dev>
References: <559346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559346/commits/0fda9d56b18c6d6acc7d40f33b72e29499c9e4cd
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/typegist/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/typegist/default.nix

diff --git a/pkgs/development/ocaml-modules/typegist/default.nix b/pkgs/development/ocaml-modules/typegist/default.nix
new file mode 100644
index 000000000000..583c02c67ba2
--- /dev/null
+++ b/pkgs/development/ocaml-modules/typegist/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchzip,
+  buildTopkgPackage,
+}:
+
+buildTopkgPackage rec {
+  pname = "typegist";
+  version = "0.0.0";
+
+  minimalOCamlVersion = "5.5.0";
+
+  src = fetchzip {
+    url = "https://erratique.ch/software/typegist/releases/typegist-${version}.tbz";
+    hash = "sha256-zt37VVZnlxvzw7idYw9v34rNiuJkWG37DqaqkzLDRXI=";
+  };
+
+  doCheck = true;
+
+  meta = {
+    description = "The essence of OCaml types as values";
+    longDescription = ''
+      This dynamic type representation can be used to devise generic
+      type-indexed functions — value serializers, generators, differs, editors,
+      FFI glue, etc. Any accessible type can be described up to the limits
+      defined by its public interface.
+
+      Typegist does not model OCaml’s type language in full detail. It focuses
+      on a core structural subset decorated with typed-indexed metadata to
+      provide an ergonomic interface for both producers and processors of the
+      representation.
+    '';
+    homepage = "https://erratique.ch/software/typegist";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ toastal ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ee26c8e5b3f1..6aa3032dc50f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2200,6 +2200,8 @@ let
 
         twt = callPackage ../development/ocaml-modules/twt { };
 
+        typegist = callPackage ../development/ocaml-modules/typegist { };
+
         type_eq = callPackage ../development/ocaml-modules/type_eq { };
 
         type_id = callPackage ../development/ocaml-modules/type_id { };
