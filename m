From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/61] ocamlPackages.gdal: init at 0.11.0
Date: Wed, 25 Feb 2026 15:29:02 +0000
Message-ID: <494069.patch.ac36ee7906b7@nixpkgs.nixlore.dev>
In-Reply-To: <494069@nixpkgs.nixlore.dev>
References: <494069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494069/commits/ac36ee7906b7e66c6f8a07995ac48745d943ba9d
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/gdal/default.nix            | 34 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/gdal/default.nix

diff --git a/pkgs/development/ocaml-modules/gdal/default.nix b/pkgs/development/ocaml-modules/gdal/default.nix
new file mode 100644
index 000000000000..4dc5e7b71a4f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gdal/default.nix
@@ -0,0 +1,34 @@
+{
+  buildDunePackage,
+  ctypes-foreign,
+  fetchurl,
+  gdal,
+  lib,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "gdal";
+  version = "0.11.0";
+  src = fetchurl {
+    url = "https://github.com/ocaml-gdal/ocaml-gdal/archive/refs/tags/v${finalAttrs.version}.tar.gz";
+    hash = "sha256-fW6bX4cv8eW2dsbv0SaeQwRpuPWB0mGzokQVjCaA8Z8=";
+  };
+  postPatch = ''
+    substituteInPlace src/lib.ml \
+      --replace-fail '"libgdal.so"' '"${gdal}/lib/libgdal.so"'
+  '';
+
+  propagatedBuildInputs = [
+    ctypes-foreign
+    gdal
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "OCaml GDAL and OGR bindings";
+    homepage = "https://github.com/ocaml-gdal/ocaml-gdal";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vog ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b751fbaebd43..cde3fca4fd0d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -701,6 +701,8 @@ let
 
         gd = callPackage ../development/ocaml-modules/gd { inherit (pkgs) gd; };
 
+        gdal = callPackage ../development/ocaml-modules/gdal { inherit (pkgs) gdal; };
+
         gen = callPackage ../development/ocaml-modules/gen { };
 
         gen_js_api = callPackage ../development/ocaml-modules/gen_js_api { };
