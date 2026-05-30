From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] camlp5: propagate findlib deps pcre2 and fmt
Date: Sat, 30 May 2026 14:11:02 +0000
Message-ID: <525966.patch.74a82ccd8e85@nixpkgs.nixlore.dev>
In-Reply-To: <525966@nixpkgs.nixlore.dev>
References: <525966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525966/commits/74a82ccd8e8535d32afb1c3f0db9c97cdc088322
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

camlp5's META requires pcre2 and fmt, but they were only buildInputs, so
findlib consumers of camlp5 could not resolve them. Move them to
propagatedBuildInputs.
---
 pkgs/development/tools/ocaml/camlp5/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/camlp5/default.nix b/pkgs/development/tools/ocaml/camlp5/default.nix
index 4a8cd807a53f..e2931d73ddc3 100644
--- a/pkgs/development/tools/ocaml/camlp5/default.nix
+++ b/pkgs/development/tools/ocaml/camlp5/default.nix
@@ -8,6 +8,7 @@
   makeWrapper,
   rresult,
   bos,
+  fmt,
   pcre2,
   re,
   camlp-streams,
@@ -52,12 +53,15 @@ stdenv.mkDerivation (
 
     buildInputs = lib.optionals recent [
       bos
-      pcre2
       re
       rresult
     ];
 
-    propagatedBuildInputs = lib.optional recent camlp-streams;
+    propagatedBuildInputs = lib.optionals recent [
+      camlp-streams
+      pcre2
+      fmt
+    ];
 
     strictDeps = true;
 
