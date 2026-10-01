From: "Viktor Walter" <viktor.walter@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sudo: mitigating vulnerability CVE-2026-35535
Date: Thu, 01 Oct 2026 18:34:31 +0000
Message-ID: <569119.patch.827da1b9ca77@nixpkgs.nixlore.dev>
In-Reply-To: <569119@nixpkgs.nixlore.dev>
References: <569119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569119/commits/827da1b9ca7731b19f3b607f1b48daaa68850397
X-GitHub-Login: ViktorWalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sudo/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/su/sudo/package.nix b/pkgs/by-name/su/sudo/package.nix
index 4bcce4ad2d05..fe1fb743035d 100644
--- a/pkgs/by-name/su/sudo/package.nix
+++ b/pkgs/by-name/su/sudo/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   buildPackages,
   coreutils,
   pam,
@@ -29,6 +30,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SjihqzrbEZklftwqfEor1xRmXrYFsENohDsG2tos/Ps=";
   };
 
+  patches = [
+    # CVE-2026-35535: treat failed privilege drop before running the mailer as fatal
+    (fetchpatch {
+      name = "CVE-2026-35535.patch";
+      url = "https://github.com/sudo-project/sudo/commit/3e474c2f201484be83d994ae10a4e20e8c81bb69.patch";
+      hash = "sha256-Kq3moF9rkRhOhknzZAyF02aW0h+GR0iQ8m2PqCKbPto=";
+    })
+  ];
+
   prePatch = ''
     # do not set sticky bit in nix store
     substituteInPlace src/Makefile.in --replace 04755 0755
