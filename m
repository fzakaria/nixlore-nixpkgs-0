From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ocamlPackages.eris: init at 1.0.0-unstable-2026-03-11
Date: Mon, 24 Aug 2026 13:35:51 +0000
Message-ID: <556069.patch.dd5f7064840b@nixpkgs.nixlore.dev>
In-Reply-To: <556069@nixpkgs.nixlore.dev>
References: <556069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556069/commits/dd5f7064840b67fb2238e6c113a90aa8a7a67e86
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/eris/default.nix            | 79 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/eris/default.nix

diff --git a/pkgs/development/ocaml-modules/eris/default.nix b/pkgs/development/ocaml-modules/eris/default.nix
new file mode 100644
index 000000000000..c59d55ba0441
--- /dev/null
+++ b/pkgs/development/ocaml-modules/eris/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromCodeberg,
+  unstableGitUpdater,
+  zig,
+  ctypes,
+  fmt,
+  base32,
+  monocypher,
+  js_of_ocaml,
+  crunch,
+  lwt,
+  cborl,
+  benchmark,
+  bos,
+  decoders-yojson,
+  alcotest,
+  qcheck,
+  qcheck-alcotest,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "eris";
+  version = "1.0.0-unstable-2026-03-11";
+
+  minimalOCamlVersion = "4.14";
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "eris";
+    repo = "ocaml-eris";
+    rev = "ced19e6054b4fcf546930a9ecee06055908c0b73";
+    hash = "sha256-Yng7liiDS3Pupr9c4J5vNIyomxwjPLn2GJHIO12rIWc=";
+  };
+
+  dunePackages = [
+    "eris"
+    "eris-lwt"
+    "eris_cbor"
+  ];
+
+  nativeBuildInputs = [
+    zig
+    crunch
+  ];
+
+  propagatedBuildInputs = [
+    ctypes
+    fmt
+    base32
+    monocypher
+    js_of_ocaml
+    lwt
+    cborl
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    benchmark
+    bos
+    decoders-yojson
+    alcotest
+    qcheck
+    qcheck-alcotest
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
+  meta = {
+    description = "OCaml implementation of the Encoding for Robust Immutable Storage (ERIS)";
+    homepage = "https://codeberg.org/eris/ocaml-eris";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    teams = [ lib.teams.ngi ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1b66e5908acb..7b3bc38bd012 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -606,6 +606,8 @@ let
 
         eqaf-cstruct = callPackage ../development/ocaml-modules/eqaf/cstruct.nix { };
 
+        eris = callPackage ../development/ocaml-modules/eris { };
+
         erm_xml = callPackage ../development/ocaml-modules/erm_xml { };
 
         erm_xmpp = callPackage ../development/ocaml-modules/erm_xmpp { };
