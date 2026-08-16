From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] ocamlPackages.jsonoo: init at 0.3.0
Date: Sun, 16 Aug 2026 07:19:44 +0000
Message-ID: <553241.patch.eaec534a0244@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/eaec534a0244b26019a809b10a583d213d25a6eb
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/jsonoo/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/jsonoo/default.nix

diff --git a/pkgs/development/ocaml-modules/jsonoo/default.nix b/pkgs/development/ocaml-modules/jsonoo/default.nix
new file mode 100644
index 000000000000..2f3e66226b74
--- /dev/null
+++ b/pkgs/development/ocaml-modules/jsonoo/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  ojs,
+  gen_js_api,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "jsonoo";
+  version = "0.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mlantas";
+    repo = "jsonoo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BElpGAAIiC6Y7TY7yTW60Er5YJVwbn179+vdOZB4jNY=";
+  };
+
+  nativeBuildInputs = [
+    gen_js_api
+  ];
+
+  propagatedBuildInputs = [
+    ojs
+    gen_js_api
+  ];
+
+  # Depends on unpackaged webtest
+  doCheck = false;
+
+  meta = {
+    description = "JSON library for Js_of_ocaml";
+    homepage = "https://github.com/mlantas/jsonoo";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 44a0ca0f008f..4b1d08908419 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1021,6 +1021,8 @@ let
 
         jsonm = callPackage ../development/ocaml-modules/jsonm { };
 
+        jsonoo = callPackage ../development/ocaml-modules/jsonoo { };
+
         jsont = callPackage ../development/ocaml-modules/jsont { };
 
         jsonrpc = callPackage ../development/ocaml-modules/ocaml-lsp/jsonrpc.nix { };
