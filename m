From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.fuse3: init at 3.10.0
Date: Mon, 06 Jul 2026 05:57:03 +0000
Message-ID: <538880.patch.e31461c02c11@nixpkgs.nixlore.dev>
In-Reply-To: <538880@nixpkgs.nixlore.dev>
References: <538880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538880/commits/e31461c02c110bea33623f80802ed2909af54d9c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/fuse3/default.nix           | 40 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/fuse3/default.nix

diff --git a/pkgs/development/ocaml-modules/fuse3/default.nix b/pkgs/development/ocaml-modules/fuse3/default.nix
new file mode 100644
index 000000000000..836ccb01cc1b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/fuse3/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDunePackage,
+  camlidl,
+  dune-configurator,
+  pkg-config,
+  fuse3,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "fuse3";
+  version = "3.10.0";
+
+  src = fetchFromGitHub {
+    owner = "astrada";
+    repo = "ocamlfuse";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xy3Jf4GTQP3vM6vRxBAeOIASWRuoNdlbt91eCco2zMg=";
+  };
+
+  nativeBuildInputs = [
+    camlidl
+    pkg-config
+  ];
+
+  buildInputs = [ dune-configurator ];
+
+  propagatedBuildInputs = [
+    camlidl
+    fuse3
+  ];
+
+  meta = {
+    description = "OCaml bindings for libfuse 3";
+    homepage = "https://github.com/astrada/ocamlfuse/";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 974759c5491b..8b143f80b45c 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -710,6 +710,10 @@ let
 
         functory = callPackage ../development/ocaml-modules/functory { };
 
+        fuse3 = callPackage ../development/ocaml-modules/fuse3 {
+          inherit (pkgs) fuse3;
+        };
+
         ### G ###
 
         gapi-ocaml = callPackage ../development/ocaml-modules/gapi-ocaml { };
