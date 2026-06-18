From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pfixtools: enable tests
Date: Thu, 18 Jun 2026 00:16:24 +0000
Message-ID: <532824.patch.3ef713032267@nixpkgs.nixlore.dev>
In-Reply-To: <532824@nixpkgs.nixlore.dev>
References: <532824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532824/commits/3ef713032267242960f6d2f2ee461fc2ad9fbfa4
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream Makefile is not set up to run these via 'make test', so we
have to execute them manually.

one of the tests triggers a malloc assertion error in glibc, so we
skip it.

also update substitutions to use --replace-fail per current best
practice
---
 pkgs/by-name/pf/pfixtools/package.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pf/pfixtools/package.nix b/pkgs/by-name/pf/pfixtools/package.nix
index 1733aadb6ec6..d443ec850bcb 100644
--- a/pkgs/by-name/pf/pfixtools/package.nix
+++ b/pkgs/by-name/pf/pfixtools/package.nix
@@ -61,10 +61,10 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substituteInPlace postlicyd/policy_tokens.sh \
-                      --replace /bin/bash ${bash}/bin/bash;
+                      --replace-fail /bin/bash ${bash}/bin/bash;
 
     substituteInPlace postlicyd/*_tokens.sh \
-      --replace "unsigned int" "size_t"
+      --replace-fail "unsigned int" "size_t"
   '';
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-result -Wno-error=nonnull-compare -Wno-error=format-truncation";
@@ -74,6 +74,21 @@ stdenv.mkDerivation {
     "prefix="
   ];
 
+  doCheck = true;
+  checkPhase = ''
+    (
+      cd tests;
+      for t in tst-*; do
+        if [ "$t" == "tst-spf" ]; then
+          echo skipping $t due to known glibc malloc assertion error
+        else
+          echo running test $t;
+          ./$t;
+        fi
+      done
+    )
+  '';
+
   meta = {
     description = "Collection of postfix-related tools";
     license = with lib.licenses; [ bsd3 ];
