From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] ocamlPackages.drom: init at 0.9.3
Date: Sun, 16 Aug 2026 07:19:51 +0000
Message-ID: <553241.patch.b4d58d866e52@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/b4d58d866e52f1bebc8cc9ed2f6a9a54fd299b92
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/drom/default.nix            | 71 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/drom/default.nix

diff --git a/pkgs/development/ocaml-modules/drom/default.nix b/pkgs/development/ocaml-modules/drom/default.nix
new file mode 100644
index 000000000000..409d06fdd38e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/drom/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  ppx_expect,
+  ppx_inline_test,
+  ppx_protocol_conv,
+  otoml,
+  jingoo,
+  ez_subst,
+  ez_opam_file,
+  ez_file,
+  ez_cmdliner,
+  directories,
+  bos,
+  fmt,
+  omd,
+  iso8601,
+  menhir,
+  menhirLib,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "drom";
+  version = "0.9.3";
+
+  minimalOCamlVersion = "4.14";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OCamlPro";
+    repo = "drom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R/n3mVxMVJ1Fnmy+tU5gMngF9oFbdTEiils2hJGTWzk=";
+  };
+
+  nativeBuildInputs = [ menhir ];
+
+  propagatedBuildInputs = [
+    ppx_inline_test
+    ppx_expect
+    ppx_protocol_conv
+    otoml
+    jingoo
+    ez_subst
+    ez_opam_file
+    ez_file
+    ez_cmdliner
+    directories
+    bos
+    fmt
+    omd
+    iso8601
+    menhirLib
+  ];
+
+  dunePackages = [
+    "drom"
+    "drom_lib"
+    "drom_toml"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Drom is a wrapper over opam/dune in an attempt to provide a cargo-like user experience";
+    homepage = "https://ocamlpro.github.io/drom/";
+    license = lib.licenses.WITH lib.licenses.lgpl21Only lib.licenses.ocamlLgplLinkingException;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 84f225229bda..df2b1ba2bcfa 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -498,6 +498,8 @@ let
 
         dream-pure = callPackage ../development/ocaml-modules/dream/pure.nix { };
 
+        drom = callPackage ../development/ocaml-modules/drom { };
+
         dscheck = callPackage ../development/ocaml-modules/dscheck { };
 
         dssi = callPackage ../development/ocaml-modules/dssi { };
