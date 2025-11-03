From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocb: init at 0.2
Date: Mon, 03 Nov 2025 16:03:22 +0000
Message-ID: <458144.patch.9fd7bd516cc4@nixpkgs.nixlore.dev>
In-Reply-To: <458144@nixpkgs.nixlore.dev>
References: <458144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458144/commits/9fd7bd516cc47d6bf857d4977d9b6d837a5b172b
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/ocb/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ocb/default.nix

diff --git a/pkgs/development/ocaml-modules/ocb/default.nix b/pkgs/development/ocaml-modules/ocb/default.nix
new file mode 100644
index 000000000000..9b9f245e9d05
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocb/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDunePackage,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ocb";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner = "ocamlpro";
+    repo = "ocb";
+    tag = finalAttrs.version;
+    hash = "sha256-LbAeeaPsOGd1w0I5YFrgRyFKKwIkYjMaRo2G1JUEado=";
+  };
+
+  meta = {
+    homepage = "https://github.com/ocamlpro/ocb";
+    description = "OCaml library for SVG badge generation";
+    changelog = "https://raw.githubusercontent.com/ocamlpro/ocb/${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ redianthus ];
+    mainProgram = "ocb";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 7145b4c80832..25d87f96ba1e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1491,6 +1491,8 @@ let
 
         ocamlscript = callPackage ../development/tools/ocaml/ocamlscript { };
 
+        ocb = callPackage ../development/ocaml-modules/ocb { };
+
         ocb-stubblr = callPackage ../development/ocaml-modules/ocb-stubblr { };
 
         ocf = callPackage ../development/ocaml-modules/ocf { };
