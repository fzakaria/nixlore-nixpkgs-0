From: "Julien Girard-Satabin" <julien.girard2@cea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-protoc-plugin: 4.5.0 -> 6.3.0
Date: Tue, 17 Nov 2026 13:50:59 +0000
Message-ID: <589519.patch.8536c976b7d2@nixpkgs.nixlore.dev>
In-Reply-To: <589519@nixpkgs.nixlore.dev>
References: <589519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589519/commits/8536c976b7d28eb6669a0687eb9c05324c9bfef8
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/andersfugmann/ocaml-protoc-plugin/blob/main/Changelog.md#630-2026-09-26
---
 .../ocaml-protoc-plugin/default.nix           | 31 ++++++++++++++++---
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix b/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
index 3df839c0e2d2..57aa07e5fdd7 100644
--- a/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
@@ -9,18 +9,25 @@
   ppx_deriving_yojson,
   re,
   dune-site,
+  dune-configurator,
   ppx_expect,
+  ptime,
+  base64,
+  omd_2,
+  uunf,
+  uucp,
+  uutf,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "ocaml-protoc-plugin";
-  version = "4.5.0";
+  version = "6.3.0";
 
   src = fetchFromGitHub {
-    owner = "issuu";
+    owner = "andersfugmann";
     repo = "ocaml-protoc-plugin";
     rev = finalAttrs.version;
-    hash = "sha256-ZHeOi3y2X11MmkRuthmYFSjPLoGlGTO1pnRfk/XmgPU=";
+    hash = "sha256-FGECg2RUejTmJNi2BSZnuP78ctDEWOiVwCAcazhnoOw=";
   };
 
   nativeBuildInputs = [
@@ -35,13 +42,27 @@ buildDunePackage (finalAttrs: {
     dune-site
     ppx_expect
     protobuf
+    ptime
+    base64
+    omd_2
+    uunf
+    uucp
+    uutf
   ];
+
   doCheck = true;
-  nativeCheckInputs = [ protobuf ];
+  checkInputs = [
+    dune-configurator
+  ];
+  # upstream adds std=c++17 as a flag; which somehow is not compatible with
+  # abseils's dependecy from protobuf
+  nativeCheckInputs = [
+    protobuf
+  ];
 
   meta = {
     description = "Maps google protobuf compiler to Ocaml types";
-    homepage = "https://github.com/issuu/ocaml-protoc-plugin";
+    homepage = "https://github.com/andersfugmann/ocaml-protoc-plugin";
     license = lib.licenses.asl20;
     longDescription = ''
       The goal of Ocaml protoc plugin is to create an
