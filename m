From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/81] ocamlPackages.dream: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:32:25 +0000
Message-ID: <482503.patch.0e72563fa104@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/0e72563fa1042f1505bfa09f1fc9eedb5c5e0d61
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dream/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dream/default.nix b/pkgs/development/ocaml-modules/dream/default.nix
index f7ca3b73e406..957636bc9b62 100644
--- a/pkgs/development/ocaml-modules/dream/default.nix
+++ b/pkgs/development/ocaml-modules/dream/default.nix
@@ -32,11 +32,11 @@
 }:
 
 let
-  mirage-crypto-rng-lwt = buildDunePackage rec {
+  mirage-crypto-rng-lwt = buildDunePackage (finalAttrs: {
     pname = "mirage-crypto-rng-lwt";
     version = "1.2.0";
     src = fetchurl {
-      url = "https://github.com/mirage/mirage-crypto/releases/download/v${version}/mirage-crypto-${version}.tbz";
+      url = "https://github.com/mirage/mirage-crypto/releases/download/v${finalAttrs.version}/mirage-crypto-${finalAttrs.version}.tbz";
       hash = "sha256-CVQrzZbB02j/m6iFMQX0wXgdjJTCQA3586wGEO4H5n4=";
     };
     doCheck = true;
@@ -47,7 +47,7 @@ let
       mtime
       lwt
     ];
-  };
+  });
 in
 
 buildDunePackage {
