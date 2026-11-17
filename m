From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.ocsigen-dune-rules: init at 1.0.0
Date: Tue, 17 Nov 2026 06:47:12 +0000
Message-ID: <589357.patch.65a3504715da@nixpkgs.nixlore.dev>
In-Reply-To: <589357@nixpkgs.nixlore.dev>
References: <589357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589357/commits/65a3504715dae46a9a239122f779acd67b6be11d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocsigen-dune-rules/default.nix            | 27 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ocsigen-dune-rules/default.nix

diff --git a/pkgs/development/ocaml-modules/ocsigen-dune-rules/default.nix b/pkgs/development/ocaml-modules/ocsigen-dune-rules/default.nix
new file mode 100644
index 000000000000..3e2018aa4bd5
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocsigen-dune-rules/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+  cmdliner,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ocsigen-dune-rules";
+  version = "1.0.0";
+
+  minimalOCamlVersion = "4.14";
+
+  src = fetchurl {
+    url = "https://github.com/ocsigen/ocsigen-dune-rules/releases/download/${finalAttrs.version}/ocsigen-dune-rules-${finalAttrs.version}.tbz";
+    hash = "sha256-WxyHYSIESGHeqSOeut3X14kRFd2jz1o34qtBe9bI3bo=";
+  };
+
+  buildInputs = [ cmdliner ];
+
+  meta = {
+    license = lib.licenses.mit;
+    description = "Generate Dune rules for building a client/server application or library";
+    homepage = "https://github.com/ocsigen/ocsigen-dune-rules/";
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index a5cb126c6e60..d974e05d7e48 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1613,6 +1613,8 @@ let
 
         ocplib_stuff = callPackage ../development/ocaml-modules/ocplib_stuff { };
 
+        ocsigen-dune-rules = callPackage ../development/ocaml-modules/ocsigen-dune-rules { };
+
         ocsigen-ppx-rpc = callPackage ../development/ocaml-modules/ocsigen-ppx-rpc { };
 
         ocsigen_server = callPackage ../development/ocaml-modules/ocsigen-server { };
