From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.piaf: fix build
Date: Fri, 07 Aug 2026 12:11:09 +0000
Message-ID: <550157.patch.9b9ba3931c0c@nixpkgs.nixlore.dev>
In-Reply-To: <550157@nixpkgs.nixlore.dev>
References: <550157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550157/commits/9b9ba3931c0c6d808ac39966bfe4755c09f5db71
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/piaf/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/ocaml-modules/piaf/default.nix b/pkgs/development/ocaml-modules/piaf/default.nix
index a83e8a02b6e3..b94124200444 100644
--- a/pkgs/development/ocaml-modules/piaf/default.nix
+++ b/pkgs/development/ocaml-modules/piaf/default.nix
@@ -2,6 +2,7 @@
   alcotest,
   buildDunePackage,
   fetchurl,
+  fetchpatch,
   eio-ssl,
   faraday,
   h2-eio,
@@ -30,6 +31,21 @@ buildDunePackage (finalAttrs: {
     hash = "sha256-B/qQCaUvrqrm2GEW51AH9SebGFx7x8laq5RV8hBzcPs=";
   };
 
+  patches =
+    # Compatibility with eio 1.4
+    lib.optionals (lib.versionAtLeast eio_main.version "1.4") [
+      (fetchpatch {
+        url = "https://github.com/anmonteiro/piaf/commit/5b2f44683fb7eabdb78f43848c9e0a448e741fc3.patch";
+        includes = [ "lib/*.ml" ];
+        hash = "sha256-/Y3OQtqoA4DCgs3Ai2EPCipMb/xSwDAN7+6MTFoHKXI=";
+      })
+      (fetchpatch {
+        url = "https://github.com/anmonteiro/piaf/commit/b8f5e94deea6e653025c37131bbf6833dc4c4c85.patch";
+        includes = [ "lib/*.ml" ];
+        hash = "sha256-gazYJFlM9OeuixpJnLwANZj/DVqdc8vacd1a6v35SpM=";
+      })
+    ];
+
   propagatedBuildInputs = [
     eio-ssl
     faraday
