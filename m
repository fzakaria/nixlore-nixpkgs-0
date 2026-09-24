From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cpio: pin GNU info page 'updated' time to SDE
Date: Thu, 24 Sep 2026 16:34:11 +0000
Message-ID: <566569.patch.f616c55cb3d4@nixpkgs.nixlore.dev>
In-Reply-To: <566569@nixpkgs.nixlore.dev>
References: <566569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566569/commits/f616c55cb3d4f7a3d9421a1b895f8bf05610b610
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #566543
---
 pkgs/by-name/cp/cpio/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cp/cpio/package.nix b/pkgs/by-name/cp/cpio/package.nix
index 30e608bda31f..cf902f2ed079 100644
--- a/pkgs/by-name/cp/cpio/package.nix
+++ b/pkgs/by-name/cp/cpio/package.nix
@@ -41,6 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    # This file determines the date shown in the infopage.
+    # It is unreproducible because CVE-2026-66486.patch touches it.
+    # We could reset it to SOURCE_DATE_EPOCH or the date of that patch.
+    touch -d $(date --utc --date="@''${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y-%m-%d) doc/cpio.texi
+  '';
+
   nativeBuildInputs = [
     autoreconfHook
     texinfo # for makeinfo
