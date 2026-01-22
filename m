From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] ocamlPackages.processor: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:30:50 +0000
Message-ID: <482768.patch.7e83fd4711f2@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/7e83fd4711f216fdcf0377fd48fedff9ed33a9e2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/processor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/processor/default.nix b/pkgs/development/ocaml-modules/processor/default.nix
index d4eba003ea67..ce6d3736239b 100644
--- a/pkgs/development/ocaml-modules/processor/default.nix
+++ b/pkgs/development/ocaml-modules/processor/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "processor";
   version = "0.1-unstable-2024-07-23";
 
@@ -23,8 +23,8 @@ buildDunePackage rec {
     description = "CPU topology and affinity for ocaml-multicore";
     homepage = "https://haesbaert.github.io/ocaml-processor/processor/index.html";
     downloadPage = "https://github.com/haesbaert/ocaml-processor";
-    changelog = "https://github.com/haesbaert/ocaml-processor/releases/tag/v${version}";
+    changelog = "https://github.com/haesbaert/ocaml-processor/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.ethancedwards8 ];
   };
-}
+})
