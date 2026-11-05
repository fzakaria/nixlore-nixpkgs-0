From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_ocamlPackages.elpi:_3.8.0_=E2=86=92_3.9.2?=
Date: Thu, 05 Nov 2026 13:54:52 +0000
Message-ID: <583620.patch.fbbc32f3918c@nixpkgs.nixlore.dev>
In-Reply-To: <583620@nixpkgs.nixlore.dev>
References: <583620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583620/commits/fbbc32f3918cc1cc63cffd759989c3b88638ffb4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4e725dd225fd5be89ad3132ce5558cf1cef53747)
---
 pkgs/development/ocaml-modules/elpi/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
index c7356dbb0980..b564d9969b97 100644
--- a/pkgs/development/ocaml-modules/elpi/default.nix
+++ b/pkgs/development/ocaml-modules/elpi/default.nix
@@ -16,13 +16,7 @@
   ppx_deriving_0_33,
   ppx_optcomp,
   rocqPackages,
-  version ?
-    if lib.versionAtLeast ocaml.version "4.13" then
-      "3.8.0"
-    else if lib.versionAtLeast ocaml.version "4.08" then
-      "1.20.0"
-    else
-      "1.15.2",
+  version ? if lib.versionAtLeast ocaml.version "4.13" then "3.9.2" else "1.20.0",
 }:
 
 let
@@ -34,6 +28,7 @@ in
 
 let
   fetched = rocqPackages.metaFetch {
+    release."3.9.2".hash = "sha256-aagDRp1wKfz7lOpM7fOezX8Tr5Dln2nn9ciWdPVwd8E=";
     release."3.8.0".hash = "sha256-hMJ9CX0CRHiWRDHM8t8oWvKSRip9Z0OyyKX4vV8vDNQ=";
     release."3.7.1".sha256 = "sha256-AQn0T9bAj17tAcVZdl3PTj4ri0fCXQJvAVN1dFn19GY=";
     release."3.6.2".sha256 = "sha256-BDE4L5qYZfaMt+6JivNBJIaJGeDSf5E+Kw1Wera/WFk=";
