From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/82] ocamlPackages.luv: migrate to finalAttrs
Date: Thu, 22 Jan 2026 16:25:26 +0000
Message-ID: <482737.patch.f3281bb0aeb9@nixpkgs.nixlore.dev>
In-Reply-To: <482737@nixpkgs.nixlore.dev>
References: <482737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482737/commits/f3281bb0aeb963bd418c19bde7cda27c586af521
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/luv/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
index 193edadb4b09..3360f9077a1c 100644
--- a/pkgs/development/ocaml-modules/luv/default.nix
+++ b/pkgs/development/ocaml-modules/luv/default.nix
@@ -14,12 +14,12 @@ let
       version,
       sha256,
     }:
-    buildDunePackage rec {
+    buildDunePackage (finalAttrs: {
       pname = "luv";
       inherit version;
 
       src = fetchurl {
-        url = "https://github.com/aantron/luv/releases/download/${version}/luv-${version}.tar.gz";
+        url = "https://github.com/aantron/luv/releases/download/${finalAttrs.version}/luv-${finalAttrs.version}.tar.gz";
         inherit sha256;
       };
 
@@ -52,7 +52,7 @@ let
           sternenseemann
         ];
       };
-    };
+    });
 in
 {
   luv-0-5-12 = generic {
