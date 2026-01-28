From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.gendarme: init at 0.6; init encoders
Date: Wed, 28 Jan 2026 14:31:22 +0000
Message-ID: <484748.patch.dc6d98080e4e@nixpkgs.nixlore.dev>
In-Reply-To: <484748@nixpkgs.nixlore.dev>
References: <484748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484748/commits/dc6d98080e4ee8e00dd7dd6a4680ecaee1806f6a
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/gendarme/default.nix        | 12 +++-
 .../gendarme/encoders/csv/default.nix         | 15 +++++
 .../gendarme/encoders/default.nix             | 65 +++++++++++++++++++
 .../gendarme/encoders/ezjsonm/default.nix     | 15 +++++
 .../gendarme/encoders/json/default.nix        | 13 ++++
 .../gendarme/encoders/toml/default.nix        | 15 +++++
 .../gendarme/encoders/yaml/default.nix        | 15 +++++
 .../gendarme/encoders/yojson/default.nix      | 15 +++++
 .../ocaml-modules/ppx_marshal/default.nix     | 53 +++++++++++++++
 .../ocaml-modules/ppx_marshal_ext/default.nix | 36 ++++++++++
 pkgs/top-level/ocaml-packages.nix             | 16 +++++
 11 files changed, 268 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/gendarme/encoders/csv/default.nix
 create mode 100644 pkgs/development/ocaml-modules/gendarme/encoders/default.nix
 create mode 100644 pkgs/development/ocaml-modules/gendarme/encoders/ezjsonm/default.nix
 create mode 100644 pkgs/development/ocaml-modules/gendarme/encoders/json/default.nix
 create mode 100644 pkgs/development/ocaml-modules/gendarme/encoders/toml/default.nix
 create mode 100644 pkgs/development/ocaml-modules/gendarme/encoders/yaml/default.nix
 create mode 100644 pkgs/development/ocaml-modules/gendarme/encoders/yojson/default.nix
 create mode 100644 pkgs/development/ocaml-modules/ppx_marshal/default.nix
 create mode 100644 pkgs/development/ocaml-modules/ppx_marshal_ext/default.nix

diff --git a/pkgs/development/ocaml-modules/gendarme/default.nix b/pkgs/development/ocaml-modules/gendarme/default.nix
index 4237823a2797..e18345ef90a6 100644
--- a/pkgs/development/ocaml-modules/gendarme/default.nix
+++ b/pkgs/development/ocaml-modules/gendarme/default.nix
@@ -2,11 +2,13 @@
   lib,
   buildDunePackage,
   fetchFromGitHub,
+  nix-update-script,
+  ppxlib,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "gendarme";
-  version = "0.4";
+  version = "0.6";
 
   minimalOCamlVersion = "4.13";
 
@@ -14,9 +16,15 @@ buildDunePackage (finalAttrs: {
     owner = "bensmrs";
     repo = "gendarme";
     tag = finalAttrs.version;
-    hash = "sha256-yiHBAhnWYntv+5fKG7Sa1RqsnvWIsW0YDqp+uAzpg/s=";
+    hash = "sha256-oXJq2lG8XcF/yGtIsomqYDG5sGRPvAiG2ZtKmLaZgN0=";
   };
 
+  propagatedBuildInputs = [
+    ppxlib
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Marshalling library for OCaml";
     homepage = "https://github.com/bensmrs/gendarme";
diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/csv/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/csv/default.nix
new file mode 100644
index 000000000000..3f5453e94e54
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gendarme/encoders/csv/default.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkGendarmeEncoder,
+  csv,
+  ppx_marshal_ext,
+}:
+
+mkGendarmeEncoder {
+  propagatedBuildInputs = [
+    csv
+    ppx_marshal_ext
+  ];
+
+  meta.description = "Marshal OCaml data structures to CSV";
+}
diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/default.nix
new file mode 100644
index 000000000000..f2179c46f050
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gendarme/encoders/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildDunePackage,
+  callPackage,
+
+  gendarme,
+  ocaml,
+
+  type,
+}:
+
+assert lib.elem type [
+  "csv"
+  "ezjsonm"
+  "json"
+  "toml"
+  "yaml"
+  "yojson"
+];
+
+let
+  root = ./.;
+
+  mkGendarmeEncoder =
+    {
+      buildInputs ? [ ],
+      nativeBuildInputs ? [ ],
+      propagatedBuildInputs ? [ ],
+      passthru ? { },
+      meta ? { },
+      ...
+    }@args:
+    buildDunePackage (finalAttrs: {
+      pname = "gendarme-${type}";
+
+      inherit (gendarme)
+        version
+        src
+        ;
+
+      minimalOCamlVersion = "4.13";
+
+      inherit
+        buildInputs
+        nativeBuildInputs
+        passthru
+        propagatedBuildInputs
+        ;
+
+      meta = {
+        inherit (gendarme.meta)
+          homepage
+          changelog
+          license
+          platforms
+          maintainers
+          teams
+          ;
+      }
+      // meta;
+    });
+in
+callPackage (root + "/${type}") {
+  inherit mkGendarmeEncoder;
+}
diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/ezjsonm/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/ezjsonm/default.nix
new file mode 100644
index 000000000000..898f63ded088
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gendarme/encoders/ezjsonm/default.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkGendarmeEncoder,
+  ezjsonm,
+  ppx_marshal_ext,
+}:
+
+mkGendarmeEncoder {
+  propagatedBuildInputs = [
+    ezjsonm
+    ppx_marshal_ext
+  ];
+
+  meta.description = "Marshal OCaml data structures to JSON using Ezjsonm";
+}
diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/json/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/json/default.nix
new file mode 100644
index 000000000000..fc851338c1fb
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gendarme/encoders/json/default.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  mkGendarmeEncoder,
+  gendarme-ezjsonm,
+}:
+
+mkGendarmeEncoder {
+  propagatedBuildInputs = [
+    gendarme-ezjsonm
+  ];
+
+  meta.description = "Metapackage for JSON marshalling using Gendarme";
+}
diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/toml/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/toml/default.nix
new file mode 100644
index 000000000000..166126c6836d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gendarme/encoders/toml/default.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkGendarmeEncoder,
+  ppx_marshal_ext,
+  toml,
+}:
+
+mkGendarmeEncoder {
+  propagatedBuildInputs = [
+    ppx_marshal_ext
+    toml
+  ];
+
+  meta.description = "Marshal OCaml data structures to TOML";
+}
diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/yaml/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/yaml/default.nix
new file mode 100644
index 000000000000..1a5772190238
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gendarme/encoders/yaml/default.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkGendarmeEncoder,
+  ppx_marshal_ext,
+  yaml,
+}:
+
+mkGendarmeEncoder {
+  propagatedBuildInputs = [
+    ppx_marshal_ext
+    yaml
+  ];
+
+  meta.description = "Marshal OCaml data structures to YAML";
+}
diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/yojson/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/yojson/default.nix
new file mode 100644
index 000000000000..47029e339b84
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gendarme/encoders/yojson/default.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkGendarmeEncoder,
+  ppx_marshal_ext,
+  yojson,
+}:
+
+mkGendarmeEncoder {
+  propagatedBuildInputs = [
+    ppx_marshal_ext
+    yojson
+  ];
+
+  meta.description = "Marshal OCaml data structures to JSON using Yojson";
+}
diff --git a/pkgs/development/ocaml-modules/ppx_marshal/default.nix b/pkgs/development/ocaml-modules/ppx_marshal/default.nix
new file mode 100644
index 000000000000..2d86322cfa0e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_marshal/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildDunePackage,
+  gendarme,
+  gendarme-csv,
+  gendarme-ezjsonm,
+  gendarme-toml,
+  gendarme-yaml,
+  gendarme-yojson,
+  ocaml,
+  ppxlib,
+  alcotest,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ppx_marshal";
+
+  inherit (gendarme)
+    version
+    src
+    ;
+
+  minimalOCamlVersion = "4.13";
+
+  buildInputs = [
+    gendarme
+    gendarme-csv
+    gendarme-ezjsonm
+    gendarme-toml
+    gendarme-yaml
+    gendarme-yojson
+    ppxlib
+  ];
+
+  checkInputs = [
+    alcotest
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Preprocessor extension to automatically define marshallers for OCaml types";
+
+    inherit (gendarme.meta)
+      homepage
+      changelog
+      license
+      platforms
+      maintainers
+      teams
+      ;
+  };
+})
diff --git a/pkgs/development/ocaml-modules/ppx_marshal_ext/default.nix b/pkgs/development/ocaml-modules/ppx_marshal_ext/default.nix
new file mode 100644
index 000000000000..a661f58d1966
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_marshal_ext/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildDunePackage,
+  ocaml,
+  ppxlib,
+  gendarme,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "ppx_marshal_ext";
+
+  inherit (gendarme)
+    version
+    src
+    ;
+
+  minimalOCamlVersion = "4.13";
+
+  propagatedBuildInputs = [
+    gendarme
+    ppxlib
+  ];
+
+  meta = {
+    description = "Preprocessor extension to simplify writing Gendarme encoders";
+
+    inherit (gendarme.meta)
+      homepage
+      changelog
+      license
+      platforms
+      maintainers
+      teams
+      ;
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 668529c6b9c5..8c3b92db5fe0 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -757,6 +757,18 @@ let
 
         gendarme = callPackage ../development/ocaml-modules/gendarme { };
 
+        gendarme-csv = callPackage ../development/ocaml-modules/gendarme/encoders { type = "csv"; };
+
+        gendarme-ezjsonm = callPackage ../development/ocaml-modules/gendarme/encoders { type = "ezjsonm"; };
+
+        gendarme-json = callPackage ../development/ocaml-modules/gendarme/encoders { type = "json"; };
+
+        gendarme-toml = callPackage ../development/ocaml-modules/gendarme/encoders { type = "toml"; };
+
+        gendarme-yaml = callPackage ../development/ocaml-modules/gendarme/encoders { type = "yaml"; };
+
+        gendarme-yojson = callPackage ../development/ocaml-modules/gendarme/encoders { type = "yojson"; };
+
         genspio = callPackage ../development/ocaml-modules/genspio { };
 
         get-activity = callPackage ../development/ocaml-modules/get-activity { };
@@ -1858,6 +1870,10 @@ let
 
         ppx_lun = callPackage ../development/ocaml-modules/lun/ppx.nix { };
 
+        ppx_marshal = callPackage ../development/ocaml-modules/ppx_marshal { };
+
+        ppx_marshal_ext = callPackage ../development/ocaml-modules/ppx_marshal_ext { };
+
         ppx_mikmatch = callPackage ../development/ocaml-modules/ppx_mikmatch { };
 
         ppx_monad = callPackage ../development/ocaml-modules/ppx_monad { };
