From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ocamlPackages.ppx_protocol_conv: disable for OCaml < 5.3
Date: Wed, 30 Sep 2026 07:51:32 +0000
Message-ID: <568522.patch.a29a6746b076@nixpkgs.nixlore.dev>
In-Reply-To: <568522@nixpkgs.nixlore.dev>
References: <568522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568522/commits/a29a6746b076b492516e24f7220e97b9d61878fb
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppx_protocol_conv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ppx_protocol_conv/default.nix b/pkgs/development/ocaml-modules/ppx_protocol_conv/default.nix
index 3467abacb860..a7f61a3f8553 100644
--- a/pkgs/development/ocaml-modules/ppx_protocol_conv/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_protocol_conv/default.nix
@@ -13,6 +13,8 @@ buildDunePackage (finalAttrs: {
   pname = "ppx_protocol_conv";
   version = "5.2.3";
 
+  minimalOCamlVersion = "5.3";
+
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
