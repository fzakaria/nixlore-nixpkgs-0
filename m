From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_deriving_hash: init at 0.1.4
Date: Tue, 15 Sep 2026 18:21:13 +0000
Message-ID: <563654.patch.fa6a8811aacb@nixpkgs.nixlore.dev>
In-Reply-To: <563654@nixpkgs.nixlore.dev>
References: <563654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563654/commits/fa6a8811aacb05c146fcfdf9e30e04238ba51e10
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ppx_deriving_hash/default.nix             | 50 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ppx_deriving_hash/default.nix

diff --git a/pkgs/development/ocaml-modules/ppx_deriving_hash/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_hash/default.nix
new file mode 100644
index 000000000000..a3ebb1afa970
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_deriving_hash/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+  cppo,
+  ppxlib,
+  ppx_deriving,
+  ounit2,
+}:
+
+let
+  param =
+    if lib.versionAtLeast ppxlib.version "0.36" then
+      {
+        version = "0.1.4";
+        hash = "sha256-5EYz9DwAdFW+KmE+9B+iTpsBvHJ9sMt3Dhamgz6oLUU=";
+      }
+    else
+      {
+        version = "0.1.2";
+        hash = "sha256-ss3OALD+9Dm5wtwgvQ0SSL7Cu0xWumwKmLBKPDh4Fa8=";
+      };
+in
+
+buildDunePackage (finalAttrs: {
+  pname = "ppx_deriving_hash";
+  inherit (param) version;
+
+  src = fetchurl {
+    url = "https://github.com/sim642/ppx_deriving_hash/releases/download/${finalAttrs.version}/ppx_deriving_hash-${finalAttrs.version}.tbz";
+    inherit (param) hash;
+  };
+
+  propagatedBuildInputs = [
+    ppxlib
+    ppx_deriving
+  ];
+
+  # The test suite only exists since 0.1.4.
+  doCheck = lib.versionAtLeast finalAttrs.version "0.1.4";
+  nativeCheckInputs = [ cppo ];
+  checkInputs = [ ounit2 ];
+
+  meta = {
+    homepage = "https://github.com/sim642/ppx_deriving_hash";
+    description = "OCaml PPX deriver for standard hash functions without extra dependencies";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ niols ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 110929adf504..b983290d8ef1 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1823,6 +1823,8 @@ let
 
         ppx_deriving_encoding = callPackage ../development/ocaml-modules/ppx_deriving_encoding { };
 
+        ppx_deriving_hash = callPackage ../development/ocaml-modules/ppx_deriving_hash { };
+
         ppx_deriving_protobuf = callPackage ../development/ocaml-modules/ppx_deriving_protobuf { };
 
         ppx_deriving_qcheck = callPackage ../development/ocaml-modules/qcheck/ppx_deriving_qcheck.nix { };
