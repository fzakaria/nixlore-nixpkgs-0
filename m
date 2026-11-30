From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] libressl{,_4_2,_4_3}: back-apply security patch
Date: Mon, 30 Nov 2026 12:37:17 +0000
Message-ID: <595543.patch.739806a25fe2@nixpkgs.nixlore.dev>
In-Reply-To: <595543@nixpkgs.nixlore.dev>
References: <595543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595543/commits/739806a25fe288c0d39f1bc0dd17930a385ee781
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libressl 4.2 isn't supported upstream, but is still available in NixOS
26.05.  libressl 4.3 is supported upstream, and I'm somewhat surprised
the patch hasn't been back-applied there.

Partialy fixes #580855.

Not-cherry-picked-because: nixpkgs-unstable has dropped v4.2
---
 pkgs/by-name/li/libressl/default.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index b6173141e713..66df9716e241 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -5,6 +5,7 @@
   cmake,
   cacert,
   fetchpatch,
+  fetchpatch2,
   buildShared ? !stdenv.hostPlatform.isStatic,
 }:
 
@@ -139,6 +140,29 @@ let
     url = "https://github.com/libressl/portable/commit/a15ea0710398eaeed3be53cf643e80a1e80c981d.patch";
     hash = "sha256-Mlf4SrGCCqALQicbGtmVGdkdfcE8DEGYkOuVyG2CozM=";
   };
+
+  # Back-apply a security patch from v4.4.1.
+  #
+  # https://tracker.security.nixos.org/suggestions/by-id/62597
+  # https://www.vulncheck.com/advisories/libressl-ocspcheck-through-4.4.0-cleartext-transmission-of-ocsp-requests-via-url2host
+  # https://github.com/NixOS/nixpkgs/issues/580855
+  #
+  # This is a slightly awkward patch because of the way libressl is built:
+  # we're taking a patch from the upstream repository and adapting it to fix
+  # the layout of the OpenBSD distribution tarball.
+  oscpCleartextPatch = (
+    fetchpatch2 {
+      url = "https://github.com/openbsd/src/commit/0f7039667044d1cd252cc72134e499186da4da25.patch";
+      hash = "sha256-nWYL3eCxeriljchfeCjky0fjNu5tx8rHbx2qrbPqiWU=";
+
+      # Rearrange the patch to match the source layout.
+      stripLen = 2;
+      extraPrefix = "apps/";
+
+      # Strip the CVS metadata changes, as these don't cleanly back-apply.
+      hunks = [ "x1" ];
+    }
+  );
 in
 {
   # 4.2 was released October 2025 and will become unsupported on October 22,
@@ -148,6 +172,7 @@ in
     hash = "sha256-QGPmWbx5VzFG0PqrAa0odi9RQazcOd8pJH/CVarfGHw=";
     patches = [
       common-cmake-install-full-dirs-patch
+      oscpCleartextPatch
     ];
   };
 
@@ -156,5 +181,6 @@ in
   libressl_4_3 = generic {
     version = "4.3.4";
     hash = "sha256-V8iy+Mb5UFWHq67dqwA+okPWFe237XGVeWgSH8Yxa9Y=";
+    patches = [ oscpCleartextPatch ];
   };
 }
