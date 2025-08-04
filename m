From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.logs: ocamlPackages.logs: refactor to use buildTopkg
Date: Mon, 04 Aug 2025 07:52:31 +0000
Message-ID: <430848.patch.7c7da63790c6@nixpkgs.nixlore.dev>
In-Reply-To: <430848@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848/commits/7c7da63790c6707de67ff293fcedd997c466cbfe
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/logs/default.nix            | 63 ++++++++-----------
 1 file changed, 26 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
index 2befcaa51dcc..864ec2e97077 100644
--- a/pkgs/development/ocaml-modules/logs/default.nix
+++ b/pkgs/development/ocaml-modules/logs/default.nix
@@ -3,18 +3,17 @@
   stdenv,
   fetchurl,
   ocaml,
-  findlib,
-  ocamlbuild,
   topkg,
-  result,
-  lwt,
+  buildTopkgPackage,
+  cmdlinerSupport ? true,
   cmdliner,
-  fmt,
   fmtSupport ? lib.versionAtLeast ocaml.version "4.08",
-  js_of_ocaml-compiler,
+  fmt,
   jsooSupport ? true,
+  js_of_ocaml-compiler,
   lwtSupport ? true,
-  cmdlinerSupport ? true,
+  lwt,
+  result,
 }:
 let
   pname = "logs";
@@ -49,39 +48,29 @@ let
   optional_buildInputs = map (d: d.pkg) (lib.filter (d: d.enabled) optional_deps);
 in
 
-if lib.versionOlder ocaml.version "4.03" then
-  throw "logs is not available for OCaml ${ocaml.version}"
-else
-
-  stdenv.mkDerivation rec {
-    name = "ocaml${ocaml.version}-${pname}-${version}";
-    version = "0.8.0";
+buildTopkgPackage rec {
+  inherit pname;
+  version = "0.8.0";
 
-    src = fetchurl {
-      url = "${webpage}/releases/${pname}-${version}.tbz";
-      hash = "sha256-mmFRQJX6QvMBIzJiO2yNYF1Ce+qQS2oNF3+OwziCNtg=";
-    };
+  minimalOCamlVersion = "4.03";
 
-    nativeBuildInputs = [
-      ocaml
-      findlib
-      ocamlbuild
-      topkg
-    ];
-    buildInputs = [ topkg ] ++ optional_buildInputs;
-    propagatedBuildInputs = [ result ];
+  src = fetchurl {
+    url = "${webpage}/releases/${pname}-${version}.tbz";
+    hash = "sha256-mmFRQJX6QvMBIzJiO2yNYF1Ce+qQS2oNF3+OwziCNtg=";
+  };
 
-    strictDeps = true;
+  buildInputs = [ topkg ] ++ optional_buildInputs;
+  propagatedBuildInputs = [ result ];
 
-    buildPhase = "${topkg.run} build ${lib.escapeShellArgs enable_flags}";
+  strictDeps = true;
 
-    inherit (topkg) installPhase;
+  buildPhase = "${topkg.run} build ${lib.escapeShellArgs enable_flags}";
 
-    meta = with lib; {
-      description = "Logging infrastructure for OCaml";
-      homepage = webpage;
-      inherit (ocaml.meta) platforms;
-      maintainers = [ maintainers.sternenseemann ];
-      license = licenses.isc;
-    };
-  }
+  meta = with lib; {
+    description = "Logging infrastructure for OCaml";
+    homepage = webpage;
+    inherit (ocaml.meta) platforms;
+    maintainers = [ maintainers.sternenseemann ];
+    license = licenses.isc;
+  };
+}
