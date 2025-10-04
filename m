From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] ocamlPackages.ssl: make use of lib.licenses
Date: Sat, 04 Oct 2025 14:58:42 +0000
Message-ID: <448555.patch.b3a4bf8186c2@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/b3a4bf8186c2f736dc93f2cbd8b66cc093e0e4ff
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ssl/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ssl/default.nix b/pkgs/development/ocaml-modules/ssl/default.nix
index fea4be04f8a3..fc0a75ca140f 100644
--- a/pkgs/development/ocaml-modules/ssl/default.nix
+++ b/pkgs/development/ocaml-modules/ssl/default.nix
@@ -37,7 +37,10 @@ buildDunePackage rec {
   meta = {
     homepage = "http://savonet.rastageeks.org/";
     description = "OCaml bindings for libssl";
-    license = "LGPL+link exception";
+    license = with lib.licenses; [
+      lgpl21Plus
+      ocamlLgplLinkingException
+    ];
     maintainers = with lib.maintainers; [
       anmonteiro
       dandellion
