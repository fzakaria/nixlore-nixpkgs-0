From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antiword: fix build on darwin
Date: Wed, 11 Nov 2026 19:30:37 +0000
Message-ID: <586874.patch.cdfac95f4571@nixpkgs.nixlore.dev>
In-Reply-To: <586874@nixpkgs.nixlore.dev>
References: <586874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586874/commits/cdfac95f4571547f72316285a1ace521d488c907
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Makefile hardcodes gcc, which is not available in the darwin stdenv.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/an/antiword/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antiword/package.nix b/pkgs/by-name/an/antiword/package.nix
index 9537357ebf22..4db4e39eeea1 100644
--- a/pkgs/by-name/an/antiword/package.nix
+++ b/pkgs/by-name/an/antiword/package.nix
@@ -17,7 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./10_fix_buffer_overflow_wordole_c_CVE-2014-8123.patch ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  makeFlags = [
+    "PREFIX=$(out)"
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "LD=${stdenv.cc.targetPrefix}cc"
+  ];
 
   installTargets = [ "global_install" ];
 
