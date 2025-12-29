From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.smtml: disable for OCaml < 4.14
Date: Mon, 29 Dec 2025 15:32:27 +0000
Message-ID: <475075.patch.ba8dfff11dfc@nixpkgs.nixlore.dev>
In-Reply-To: <475075@nixpkgs.nixlore.dev>
References: <475075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475075/commits/ba8dfff11dfc9e054de68d7dbe95b51dba05d0ce
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/smtml/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
index 0d5753568d74..ba308fdb135c 100644
--- a/pkgs/development/ocaml-modules/smtml/default.nix
+++ b/pkgs/development/ocaml-modules/smtml/default.nix
@@ -36,16 +36,21 @@ buildDunePackage (finalAttrs: {
     hash = "sha256-IFjaZcwBiM/xA39W+FuJ87OSEvAhvhEsZ1cF2KrxrhY=";
   };
 
+  minimalOCamlVersion = "4.14";
+
   nativeBuildInputs = [
     menhir
   ];
 
+  buildInputs = [
+    dune-build-info
+  ];
+
   propagatedBuildInputs = [
     bos
     cmdliner
     dolmen_model
     dolmen_type
-    dune-build-info
     fpath
     hc
     menhirLib
