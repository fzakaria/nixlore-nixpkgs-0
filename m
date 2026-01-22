From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] ocamlPackages.ppx_show: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:30:42 +0000
Message-ID: <482768.patch.3e687038c36f@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/3e687038c36f46be137dd1979e7190fe17d6cc54
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppx_show/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_show/default.nix b/pkgs/development/ocaml-modules/ppx_show/default.nix
index 2df2ef6412b1..02a8b4baa3cb 100644
--- a/pkgs/development/ocaml-modules/ppx_show/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_show/default.nix
@@ -6,14 +6,14 @@
   ppxlib,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "ppx_show";
   version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "thierry-martinez";
-    repo = pname;
-    rev = "v${version}";
+    repo = "ppx_show";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-YwWAdOtb0zg2hqNkGRiigz/Pci8Jy/QD+WyUEohEsns=";
   };
 
@@ -23,9 +23,9 @@ buildDunePackage rec {
   ];
 
   meta = {
-    homepage = "https://github.com/thierry-martinez/${pname}";
+    homepage = "https://github.com/thierry-martinez/ppx_show";
     description = "OCaml PPX deriver for deriving show based on ppxlib";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ niols ];
   };
-}
+})
