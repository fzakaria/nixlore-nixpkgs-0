From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] ocamlPackages.ppx_deriving_encoding: init at 0.4.2
Date: Sun, 16 Aug 2026 07:19:45 +0000
Message-ID: <553241.patch.bb5fa6774d8c@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/bb5fa6774d8c96337cbacb13230dc92eeff424a4
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ppx_deriving_encoding/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ppx_deriving_encoding/default.nix

diff --git a/pkgs/development/ocaml-modules/ppx_deriving_encoding/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_encoding/default.nix
new file mode 100644
index 000000000000..34ddf6fd08f3
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_deriving_encoding/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitLab,
+  ppxlib,
+  json-data-encoding,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ppx_deriving_encoding";
+  version = "0.4.2";
+
+  minimalOCamlVersion = "4.13";
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "o-labs";
+    repo = "ppx_deriving_encoding";
+    tag = finalAttrs.version;
+    hash = "sha256-EJTc5nYvKXkYlfFyTKRm7z/H9EKWtHZFmhyjYCUAMUs=";
+  };
+
+  propagatedBuildInputs = [
+    ppxlib
+    json-data-encoding
+  ];
+
+  meta = {
+    description = "Ppx deriver for json_encoding";
+    homepage = "https://gitlab.com/o-labs/ppx_deriving_encoding";
+    license = lib.licenses.WITH lib.licenses.lgpl21Only lib.licenses.ocamlLgplLinkingException;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 4b1d08908419..fde2980f868a 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1784,6 +1784,8 @@ let
           cmdliner = cmdliner_1;
         };
 
+        ppx_deriving_encoding = callPackage ../development/ocaml-modules/ppx_deriving_encoding { };
+
         ppx_deriving_protobuf = callPackage ../development/ocaml-modules/ppx_deriving_protobuf { };
 
         ppx_deriving_qcheck = callPackage ../development/ocaml-modules/qcheck/ppx_deriving_qcheck.nix { };
