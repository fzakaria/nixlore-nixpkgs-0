From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/6]_ocamlPackages.windtrap:_0.1.0_=E2=86=92_0.3.1?=
Date: Tue, 10 Nov 2026 14:36:32 +0000
Message-ID: <586157.patch.40aaecc7e659@nixpkgs.nixlore.dev>
In-Reply-To: <586157@nixpkgs.nixlore.dev>
References: <586157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586157/commits/40aaecc7e65946455f0f1299fe7d2b9cccdaab0f
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/windtrap/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/windtrap/default.nix b/pkgs/development/ocaml-modules/windtrap/default.nix
index f5e1f82e123c..0d6aceb90401 100644
--- a/pkgs/development/ocaml-modules/windtrap/default.nix
+++ b/pkgs/development/ocaml-modules/windtrap/default.nix
@@ -4,14 +4,14 @@
   buildDunePackage,
 }:
 
-buildDunePackage {
+buildDunePackage (finalAttrs: {
   pname = "windtrap";
-  version = "0.1.0";
-  minimalOCamlVersion = "5.0";
+  version = "0.3.1";
+  minimalOCamlVersion = "5.2";
 
   src = fetchurl {
-    url = "https://github.com/invariant-hq/windtrap/releases/download/0.1.0/windtrap-0.1.0.tbz";
-    hash = "sha256-IkGylLJO1dVuqLg00pbm+rxdvdkkqJ9RwUsA2mbFCiU=";
+    url = "https://github.com/invariant-hq/windtrap/releases/download/v${finalAttrs.version}/windtrap-${finalAttrs.version}.tbz";
+    hash = "sha256-mox5Jsd7HCWAEOAn6yGRZORqA2v+LfMrNLh4GITI0Rw=";
   };
 
   doCheck = true;
@@ -28,4 +28,4 @@ buildDunePackage {
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.joblade ];
   };
-}
+})
