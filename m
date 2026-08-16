From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] ocamlPackages.ppx_protocol_conv: init at 5.2.3
Date: Sun, 16 Aug 2026 07:19:46 +0000
Message-ID: <553241.patch.1f815265573d@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/1f815265573dd8161a2a745cd40f3617e2936981
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ppx_protocol_conv/default.nix             | 41 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ppx_protocol_conv/default.nix

diff --git a/pkgs/development/ocaml-modules/ppx_protocol_conv/default.nix b/pkgs/development/ocaml-modules/ppx_protocol_conv/default.nix
new file mode 100644
index 000000000000..3467abacb860
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_protocol_conv/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  ppxlib,
+  ppx_expect,
+  ppx_sexp_conv,
+  sexplib,
+  alcotest,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ppx_protocol_conv";
+  version = "5.2.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "andersfugmann";
+    repo = "ppx_protocol_conv";
+    tag = finalAttrs.version;
+    hash = "sha256-G6zMgHioPUCh2i50cjQ6talN8CYO6UhEaWgi0xe3CWA=";
+  };
+
+  propagatedBuildInputs = [ ppxlib ];
+
+  doCheck = true;
+  checkInputs = [
+    ppx_expect
+    ppx_sexp_conv
+    sexplib
+    alcotest
+  ];
+
+  meta = {
+    description = "Pluggable serialization and deserialization of ocaml data strucures based on type_conv";
+    homepage = "https://github.com/andersfugmann/ppx_protocol_conv";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index fde2980f868a..d8cf970eb5a1 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1814,6 +1814,8 @@ let
 
         ppx_monad = callPackage ../development/ocaml-modules/ppx_monad { };
 
+        ppx_protocol_conv = callPackage ../development/ocaml-modules/ppx_protocol_conv { };
+
         ppx_repr = callPackage ../development/ocaml-modules/repr/ppx.nix { };
 
         ppx_show = callPackage ../development/ocaml-modules/ppx_show { };
