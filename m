From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/87] ocamlPackages.memprof-limits: migrate to finalAttrs
Date: Thu, 22 Jan 2026 15:31:26 +0000
Message-ID: <482714.patch.665179443ed1@nixpkgs.nixlore.dev>
In-Reply-To: <482714@nixpkgs.nixlore.dev>
References: <482714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482714/commits/665179443ed1ab1fe19dc5bd97ece63ca430a8bc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/memprof-limits/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/memprof-limits/default.nix b/pkgs/development/ocaml-modules/memprof-limits/default.nix
index b250c6be3853..66af6ba1810f 100644
--- a/pkgs/development/ocaml-modules/memprof-limits/default.nix
+++ b/pkgs/development/ocaml-modules/memprof-limits/default.nix
@@ -5,14 +5,14 @@
   ocaml,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "memprof-limits";
   version = "0.2.1";
 
   src = fetchFromGitLab {
     owner = "gadmm";
-    repo = pname;
-    rev = "v${version}";
+    repo = "memprof-limits";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-Pmuln5TihPoPZuehZlqPfERif6lf7O+0454kW9y3aKc=";
   };
 
@@ -25,4 +25,4 @@ buildDunePackage rec {
     maintainers = with lib.maintainers; [ alizter ];
     broken = !(lib.versionOlder ocaml.version "5.0.0");
   };
-}
+})
