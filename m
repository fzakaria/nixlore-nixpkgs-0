From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] ocamlPackages.ocsigen_server: refer to the dev output of dependencies
Date: Sun, 27 Sep 2026 09:38:04 +0000
Message-ID: <567406.patch.d8bcdd1959c6@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/d8bcdd1959c6be9e05da02f4fb1cf2e34e72ce64
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stub libraries of the dependencies may live in their dev output.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 .../ocaml-modules/ocsigen-server/default.nix  | 36 +++++++++----------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocsigen-server/default.nix b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
index 1d53de47f70e..2d2edce52f37 100644
--- a/pkgs/development/ocaml-modules/ocsigen-server/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
@@ -30,25 +30,23 @@
 }:
 
 let
-  mkpath = p: "${p}/lib/ocaml/${ocaml.version}/site-lib/stublibs";
-in
-
-let
-  caml_ld_library_path = lib.concatMapStringsSep ":" mkpath [
-    bigstringaf
-    lwt
-    ssl
-    cstruct
-    mirage-crypto
-    zarith
-    mirage-crypto-ec
-    ptime
-    mirage-crypto-rng
-    mtime
-    ca-certs
-    cryptokit
-    re
-  ];
+  caml_ld_library_path =
+    lib.makeSearchPathOutput "dev" "lib/ocaml/${ocaml.version}/site-lib/stublibs"
+      [
+        bigstringaf
+        lwt
+        ssl
+        cstruct
+        mirage-crypto
+        zarith
+        mirage-crypto-ec
+        ptime
+        mirage-crypto-rng
+        mtime
+        ca-certs
+        cryptokit
+        re
+      ];
 in
 
 buildDunePackage (finalAttrs: {
