From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ocamlPackages.opam-0install-cudf: init at 0.5.0
Date: Mon, 13 Oct 2025 09:08:47 +0000
Message-ID: <451607.patch.25efcfc90683@nixpkgs.nixlore.dev>
In-Reply-To: <451607@nixpkgs.nixlore.dev>
References: <451607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451607/commits/25efcfc90683785ac7f2d3517c35369e7f4295bf
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opam-0install-cudf/default.nix            | 50 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/opam-0install-cudf/default.nix

diff --git a/pkgs/development/ocaml-modules/opam-0install-cudf/default.nix b/pkgs/development/ocaml-modules/opam-0install-cudf/default.nix
new file mode 100644
index 000000000000..3fc260f43ead
--- /dev/null
+++ b/pkgs/development/ocaml-modules/opam-0install-cudf/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  _0install-solver,
+  alcotest,
+  cudf,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "opam-0install-cudf";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "ocaml-opam";
+    repo = "opam-0install-cudf";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-TETfvR1Di4c8CylsKnMal/GfQcqMSr36o7511u1bYYs=";
+  };
+
+  propagatedBuildInputs = [
+    cudf
+    _0install-solver
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    alcotest
+  ];
+
+  meta = {
+    homepage = "https://github.com/ocaml-opam/opam-0install-cudf";
+    description = "Opam solver using 0install backend using the CUDF interface";
+    longDescription = ''
+      Opam's default solver is designed to maintain a set of packages
+      over time, minimising disruption when installing new programs and
+      finding a compromise solution across all packages.
+
+      In many situations (e.g. CI, local roots or duniverse builds) this
+      is not necessary, and we can get a solution much faster by using
+      a different algorithm.
+
+      This package provides a generic solver library which uses 0install's
+      solver library. The library uses the CUDF library in order to interface
+      with opam as it is the format common used to talk to all the supported solvers.
+    '';
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.stepbrobd ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0238b551db01..8b5f4d3ca9eb 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1574,6 +1574,8 @@ let
 
         omd = callPackage ../development/ocaml-modules/omd { };
 
+        opam-0install-cudf = callPackage ../development/ocaml-modules/opam-0install-cudf { };
+
         opam-core = callPackage ../development/ocaml-modules/opam-core {
           inherit (pkgs) opam;
         };
