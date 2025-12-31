From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] ocamlPackages.tls-eio: disable checks for OCaml < 5.1
Date: Wed, 31 Dec 2025 09:58:21 +0000
Message-ID: <475538.patch.1ab168f1724f@nixpkgs.nixlore.dev>
In-Reply-To: <475538@nixpkgs.nixlore.dev>
References: <475538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475538/commits/1ab168f1724fab120cb8d6171519fabe5d5fe88e
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tls/eio.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/tls/eio.nix b/pkgs/development/ocaml-modules/tls/eio.nix
index f04129b6d26b..26543b4d9be7 100644
--- a/pkgs/development/ocaml-modules/tls/eio.nix
+++ b/pkgs/development/ocaml-modules/tls/eio.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  ocaml,
   buildDunePackage,
   crowbar,
   eio,
@@ -19,7 +21,7 @@ buildDunePackage {
 
   __darwinAllowLocalNetworking = true;
 
-  doCheck = true;
+  doCheck = lib.versionAtLeast ocaml.version "5.1";
   nativeCheckInputs = [
     mdx.bin
   ];
