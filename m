From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.elpi: 3.7.1 -> 3.8.0
Date: Mon, 21 Sep 2026 11:41:57 +0000
Message-ID: <565513.patch.0b2173e0fddc@nixpkgs.nixlore.dev>
In-Reply-To: <565513@nixpkgs.nixlore.dev>
References: <565513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565513/commits/0b2173e0fddc67765eb6f208546fe8fdc7fd8fef
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e12ac3d04435a409db95cc6586e602a65b8cf2cb)
---
 pkgs/development/ocaml-modules/elpi/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
index 4ffe85a7ef77..c7356dbb0980 100644
--- a/pkgs/development/ocaml-modules/elpi/default.nix
+++ b/pkgs/development/ocaml-modules/elpi/default.nix
@@ -18,7 +18,7 @@
   rocqPackages,
   version ?
     if lib.versionAtLeast ocaml.version "4.13" then
-      "3.7.1"
+      "3.8.0"
     else if lib.versionAtLeast ocaml.version "4.08" then
       "1.20.0"
     else
@@ -34,6 +34,7 @@ in
 
 let
   fetched = rocqPackages.metaFetch {
+    release."3.8.0".hash = "sha256-hMJ9CX0CRHiWRDHM8t8oWvKSRip9Z0OyyKX4vV8vDNQ=";
     release."3.7.1".sha256 = "sha256-AQn0T9bAj17tAcVZdl3PTj4ri0fCXQJvAVN1dFn19GY=";
     release."3.6.2".sha256 = "sha256-BDE4L5qYZfaMt+6JivNBJIaJGeDSf5E+Kw1Wera/WFk=";
     release."3.6.1".sha256 = "sha256-zoVgRqNAXeCgk3zGntVkkZxIiQrCU5+ONeI97BiT674=";
@@ -108,7 +109,8 @@ buildDunePackage {
       [
         ppx_deriving_0_15
       ]
-  );
+  )
+  ++ lib.optional (lib.versionAtLeast version "3.8" || version == "dev") atdgen-runtime;
 
   passthru.updateScript = ./update.sh;
 
