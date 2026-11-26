From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.ocamlformat: Enable structured attrs
Date: Thu, 26 Nov 2026 18:41:12 +0000
Message-ID: <593759.patch.9cb2a312527e@nixpkgs.nixlore.dev>
In-Reply-To: <593759@nixpkgs.nixlore.dev>
References: <593759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593759/commits/9cb2a312527ecf1e8314e82fe9a9d9f86c23206a
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocamlformat/ocamlformat-lib.nix   | 1 +
 .../ocaml-modules/ocamlformat/ocamlformat-rpc-lib.nix            | 1 +
 pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix       | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ocamlformat/ocamlformat-lib.nix b/pkgs/development/ocaml-modules/ocamlformat/ocamlformat-lib.nix
index 1df6705a3965..d51d8caa7f1e 100644
--- a/pkgs/development/ocaml-modules/ocamlformat/ocamlformat-lib.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat/ocamlformat-lib.nix
@@ -21,6 +21,7 @@ buildDunePackage {
 
   propagatedBuildInputs = library_deps;
 
+  __structuredAttrs = true;
   meta = {
     homepage = "https://github.com/ocaml-ppx/ocamlformat";
     description = "Auto-formatter for OCaml code (library)";
diff --git a/pkgs/development/ocaml-modules/ocamlformat/ocamlformat-rpc-lib.nix b/pkgs/development/ocaml-modules/ocamlformat/ocamlformat-rpc-lib.nix
index bcc17be1f62f..f93f6f931edd 100644
--- a/pkgs/development/ocaml-modules/ocamlformat/ocamlformat-rpc-lib.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat/ocamlformat-rpc-lib.nix
@@ -25,6 +25,7 @@ buildDunePackage {
     sexplib0
   ];
 
+  __structuredAttrs = true;
   meta = {
     homepage = "https://github.com/ocaml-ppx/ocamlformat";
     description = "Auto-formatter for OCaml code (RPC mode)";
diff --git a/pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix b/pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix
index 52edee12f4f8..c6a1e7e11c45 100644
--- a/pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix
@@ -27,6 +27,7 @@ buildDunePackage {
     (ocamlformat-lib.override { inherit version; })
   ];
 
+  __structuredAttrs = true;
   meta = {
     homepage = "https://github.com/ocaml-ppx/ocamlformat";
     description = "Auto-formatter for OCaml code";
