From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netifd: fix build with GCC 16
Date: Mon, 12 Oct 2026 19:21:02 +0000
Message-ID: <573323.patch.57a4cbc2f370@nixpkgs.nixlore.dev>
In-Reply-To: <573323@nixpkgs.nixlore.dev>
References: <573323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573323/commits/57a4cbc2f3705126e6592ce8419e52c6fef1b3f6
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With C23 (GCC 16 default), strchr() on a const pointer returns a const
pointer, which the -Werror build rejects. Apply the upstream fix.

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/ne/netifd/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ne/netifd/package.nix b/pkgs/by-name/ne/netifd/package.nix
index 0e96efa1ca96..9b06a3abd26d 100644
--- a/pkgs/by-name/ne/netifd/package.nix
+++ b/pkgs/by-name/ne/netifd/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   cmake,
   fetchgit,
+  fetchpatch,
   libnl-tiny,
   libubox,
   uci,
@@ -23,6 +24,14 @@ stdenv.mkDerivation {
     hash = "sha256-R/ryiFiKNM7zrIgzlalAK0lNJF/vzWL56E9CbptJtmI=";
   };
 
+  patches = [
+    # Fix build with C23 (GCC 16 default), where strchr() on a const pointer returns const
+    (fetchpatch {
+      url = "https://github.com/openwrt/netifd/commit/abfaaac659292de7359f9367bcee6a9bfdc758c1.patch";
+      hash = "sha256-YbxdwiHszdQs6y1ya7Vzimq/lRcSoIXhmm2gdueLuVo=";
+    })
+  ];
+
   buildInputs = [
     libnl-tiny
     libubox
