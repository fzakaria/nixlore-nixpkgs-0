From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lldpd: fix oob heap read
Date: Fri, 15 May 2026 09:53:34 +0000
Message-ID: <520381.patch.9783061bf127@nixpkgs.nixlore.dev>
In-Reply-To: <520381@nixpkgs.nixlore.dev>
References: <520381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520381/commits/9783061bf1276da0d42c1deab03ef0154f8bb4ae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2026-46433
---
 pkgs/by-name/ll/lldpd/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ll/lldpd/package.nix b/pkgs/by-name/ll/lldpd/package.nix
index 454b7903b0fb..09e459f1ff02 100644
--- a/pkgs/by-name/ll/lldpd/package.nix
+++ b/pkgs/by-name/ll/lldpd/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   fetchurl,
+  fetchpatch,
   lib,
   libevent,
   net-snmp,
@@ -19,6 +20,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-YbjLItSHnmj3glovuOHpKrtKukdzl3zwJYvDLtn1VFA=";
   };
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/lldpd/lldpd/security/advisories/GHSA-2g8p-2h3j-63m3
+      name = "CVE-2026-46433.patch";
+      url = "https://github.com/lldpd/lldpd/commit/ca931be63a9cae0fcd8e9b6ae4e916d49f141cd6.patch";
+      hash = "sha256-Zy0vp3OnFjb6f8BUsd3p+SNI2jGPr60OJviLDf/F9mU=";
+    })
+  ];
+
   configureFlags = [
     "--localstatedir=/var"
     "--enable-pie"
