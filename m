From: "Aaron L. Zeng" <me@bcc32.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.conduit-async: Add back async_ssl dependency
Date: Tue, 16 Dec 2025 01:42:18 +0000
Message-ID: <471219.patch.427dae5a60de@nixpkgs.nixlore.dev>
In-Reply-To: <471219@nixpkgs.nixlore.dev>
References: <471219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471219/commits/427dae5a60de77a3d03f5252e22baf9899aea298
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dependency is required for Cohttp_async to be able to establish
HTTPS connections.
---
 pkgs/development/ocaml-modules/conduit/async.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/conduit/async.nix b/pkgs/development/ocaml-modules/conduit/async.nix
index c883cf181c8e..13c7939f11f7 100644
--- a/pkgs/development/ocaml-modules/conduit/async.nix
+++ b/pkgs/development/ocaml-modules/conduit/async.nix
@@ -1,6 +1,7 @@
 {
   buildDunePackage,
   async,
+  async_ssl ? null,
   ppx_sexp_conv,
   ppx_here,
   uri,
@@ -25,6 +26,7 @@ buildDunePackage {
 
   propagatedBuildInputs = [
     async
+    async_ssl
     conduit
     uri
     ipaddr
