From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libressl_4_3: back-apply security patch
Date: Mon, 23 Nov 2026 15:52:50 +0000
Message-ID: <592166.patch.e68866eb9268@nixpkgs.nixlore.dev>
In-Reply-To: <592166@nixpkgs.nixlore.dev>
References: <592166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592166/commits/e68866eb9268334d94c65008c5873d28fc9da6b0
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm somewhat surprised this hasn't been back-applied by the upstream
folks.  Nonetheless, I think it's a patch we need for Nixpkgs.

Partially fixes #580855.
---
 pkgs/by-name/li/libressl/default.nix | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 015c3b3b4171..2fde88e10b5f 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -3,7 +3,7 @@
   fetchurl,
   lib,
   cmake,
-  fetchpatch,
+  fetchpatch2,
   buildShared ? !stdenv.hostPlatform.isStatic,
 }:
 
@@ -165,7 +165,28 @@ in
   libressl_4_3 = generic {
     version = "4.3.5";
     hash = "sha256-YtNJePX3jbxjnjqOvZycqsRfCWXgPG+zKJaEXF5n37c=";
-    patches = [ ];
+    patches = [
+      # Back-apply a security patch from v4.4.1.
+      #
+      # https://tracker.security.nixos.org/suggestions/by-id/62597
+      # https://www.vulncheck.com/advisories/libressl-ocspcheck-through-4.4.0-cleartext-transmission-of-ocsp-requests-via-url2host
+      # https://github.com/NixOS/nixpkgs/issues/580855
+      #
+      # This is a slightly awkward patch because of the way libressl is built:
+      # we're taking a patch from the upstream repository and adapting it to
+      # fix the layout of the OpenBSD distribution tarball.
+      (fetchpatch2 {
+        url = "https://github.com/openbsd/src/commit/0f7039667044d1cd252cc72134e499186da4da25.patch";
+        hash = "sha256-nWYL3eCxeriljchfeCjky0fjNu5tx8rHbx2qrbPqiWU=";
+
+        # Rearrange the patch to match the source layout.
+        stripLen = 2;
+        extraPrefix = "apps/";
+
+        # Strip the CVS metadata changes, as these don't cleanly back-apply.
+        hunks = [ "x1" ];
+      })
+    ];
   };
 
   # 4.4 was released October 2026 and will become unsupported on October 20,
