From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] ocamlPackages.ez_file: init at 0.5.0
Date: Sun, 16 Aug 2026 07:19:49 +0000
Message-ID: <553241.patch.f908985af668@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/f908985af668eaae4f8ac3a4da963cc7bc1559d7
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ez_file/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ez_file/default.nix

diff --git a/pkgs/development/ocaml-modules/ez_file/default.nix b/pkgs/development/ocaml-modules/ez_file/default.nix
new file mode 100644
index 000000000000..a0e9cab2ee94
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ez_file/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  re,
+  ocplib_stuff,
+  ppx_expect,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ez_file";
+  version = "0.5.0";
+
+  minimalOCamlVersion = "4.11";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OCamlPro";
+    repo = "ez_file";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Lhnx2Co2qx4mPn9U1AXJpXJY5SgMQC1VtCxeN4bcK1w=";
+  };
+
+  propagatedBuildInputs = [
+    re
+    ocplib_stuff
+    ppx_expect
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Library with helpers to manipulate files, read/write their content, search directories, etc";
+    homepage = "https://github.com/OCamlPro/ez_file";
+    license = lib.licenses.WITH lib.licenses.lgpl21Only lib.licenses.ocamlLgplLinkingException;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1ea9b09b48bd..4df10fe00ccf 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -612,6 +612,7 @@ let
 
         ez_api = callPackage ../development/ocaml-modules/ez_api { };
         ez_cmdliner = callPackage ../development/ocaml-modules/ez_cmdliner { };
+        ez_file = callPackage ../development/ocaml-modules/ez_file { };
         ez_subst = callPackage ../development/ocaml-modules/ez_subst { };
 
         ezgzip = callPackage ../development/ocaml-modules/ezgzip { };
