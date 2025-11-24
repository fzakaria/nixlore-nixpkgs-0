From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] ocamlPackages.awa: small cleaning
Date: Mon, 24 Nov 2025 23:04:49 +0000
Message-ID: <464722.patch.feec90e517f2@nixpkgs.nixlore.dev>
In-Reply-To: <464722@nixpkgs.nixlore.dev>
References: <464722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464722/commits/feec90e517f2b44b35e8c97237d0ced9d3e3cf22
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/awa/default.nix | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/awa/default.nix b/pkgs/development/ocaml-modules/awa/default.nix
index 236661b518a0..20869921a73e 100644
--- a/pkgs/development/ocaml-modules/awa/default.nix
+++ b/pkgs/development/ocaml-modules/awa/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildDunePackage,
-  fetchurl,
+  fetchFromGitHub,
   mirage-crypto,
   mirage-crypto-ec,
   mirage-crypto-rng,
@@ -19,13 +19,15 @@
   mirage-mtime,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "awa";
   version = "0.5.2";
 
-  src = fetchurl {
-    url = "https://github.com/mirage/awa-ssh/releases/download/v${version}/awa-${version}.tbz";
-    hash = "sha256-64gloekVN0YsBwUodrJc6QaNU3PGKMIZMPJWvBfzaj0=";
+  src = fetchFromGitHub {
+    owner = "mirage";
+    repo = "awa-ssh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Kby2RLLLBw3qJjHH7LMn21B2q9vaBw7SruIQYybJIw8=";
   };
 
   propagatedBuildInputs = [
@@ -50,11 +52,11 @@ buildDunePackage rec {
     mirage-mtime
   ];
 
-  meta = with lib; {
+  meta = {
     description = "SSH implementation in OCaml";
     homepage = "https://github.com/mirage/awa-ssh";
-    changelog = "https://github.com/mirage/awa-ssh/raw/v${version}/CHANGES.md";
-    license = licenses.isc;
-    maintainers = [ maintainers.sternenseemann ];
+    changelog = "https://github.com/mirage/awa-ssh/raw/v${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ sternenseemann ];
   };
-}
+})
