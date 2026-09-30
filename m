From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] ocamlPackages.ppx_lun: disable for OCaml < 5.3
Date: Wed, 30 Sep 2026 07:51:28 +0000
Message-ID: <568522.patch.588f426e76d3@nixpkgs.nixlore.dev>
In-Reply-To: <568522@nixpkgs.nixlore.dev>
References: <568522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568522/commits/588f426e76d36574fce69df10c00d23127889f7e
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lun/ppx.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/lun/ppx.nix b/pkgs/development/ocaml-modules/lun/ppx.nix
index 8c701e7042b9..c3c13af1efd9 100644
--- a/pkgs/development/ocaml-modules/lun/ppx.nix
+++ b/pkgs/development/ocaml-modules/lun/ppx.nix
@@ -10,6 +10,8 @@ buildDunePackage {
   pname = "ppx_lun";
   inherit (lun) version src;
 
+  minimalOCamlVersion = "5.3";
+
   propagatedBuildInputs = [
     lun
     ppxlib
