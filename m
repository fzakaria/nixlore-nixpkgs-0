From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.bitstring: fix license
Date: Sun, 01 Nov 2026 14:17:08 +0000
Message-ID: <581775.patch.ea6d21f5b61f@nixpkgs.nixlore.dev>
In-Reply-To: <581775@nixpkgs.nixlore.dev>
References: <581775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581775/commits/ea6d21f5b61f006c4c0099d11b5f08a60cc95839
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/ocaml-modules/bitstring/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/bitstring/default.nix b/pkgs/development/ocaml-modules/bitstring/default.nix
index 791620a77c08..cf8bc67a2e34 100644
--- a/pkgs/development/ocaml-modules/bitstring/default.nix
+++ b/pkgs/development/ocaml-modules/bitstring/default.nix
@@ -27,7 +27,12 @@ buildDunePackage (finalAttrs: {
   meta = {
     description = "This library adds Erlang-style bitstrings and matching over bitstrings as a syntax extension and library for OCaml";
     homepage = "https://github.com/xguerin/bitstring";
-    license = lib.licenses.lgpl21Plus;
+    license =
+      with lib.licenses;
+      AND [
+        lgpl21Plus
+        gpl2Plus
+      ];
     maintainers = [ lib.maintainers.maurer ];
   };
 })
