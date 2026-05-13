From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] ocamlPackages.libc: migrate to finalAttrs
Date: Wed, 13 May 2026 12:17:50 +0000
Message-ID: <519772.patch.f3b04c667432@nixpkgs.nixlore.dev>
In-Reply-To: <519772@nixpkgs.nixlore.dev>
References: <519772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519772/commits/f3b04c66743257afe0839ac55783a2de56bab1c3
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/libc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/libc/default.nix b/pkgs/development/ocaml-modules/libc/default.nix
index cd2501325ab9..0d51c6101b1b 100644
--- a/pkgs/development/ocaml-modules/libc/default.nix
+++ b/pkgs/development/ocaml-modules/libc/default.nix
@@ -5,12 +5,12 @@
   config,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "libc";
   version = "0.0.1";
 
   src = fetchurl {
-    url = "https://github.com/ocaml-sys/libc.ml/releases/download/${version}/libc-${version}.tbz";
+    url = "https://github.com/ocaml-sys/libc.ml/releases/download/${finalAttrs.version}/libc-${finalAttrs.version}.tbz";
     hash = "sha256-e5x5Yae7V6qOpq+aLZaV+6L9ldy9qDqd9Kc8nkAsENg=";
   };
 
@@ -23,4 +23,4 @@ buildDunePackage rec {
     homepage = "https://github.com/ocaml-sys/libc.ml";
     license = lib.licenses.mit;
   };
-}
+})
