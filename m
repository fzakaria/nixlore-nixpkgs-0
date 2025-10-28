From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squid: backport a fix for not prohibiting numeric domain names
Date: Tue, 28 Oct 2025 13:06:27 +0000
Message-ID: <456449.patch.698dbd9a6289@nixpkgs.nixlore.dev>
In-Reply-To: <456449@nixpkgs.nixlore.dev>
References: <456449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456449/commits/698dbd9a62894f882e993353305387b5622ecde3
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squid/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sq/squid/package.nix b/pkgs/by-name/sq/squid/package.nix
index efd5c86fd16e..384dadf43743 100644
--- a/pkgs/by-name/sq/squid/package.nix
+++ b/pkgs/by-name/sq/squid/package.nix
@@ -16,6 +16,7 @@
   cppunit,
   ipv6 ? true,
   nixosTests,
+  fetchpatch,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "squid";
@@ -28,6 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Xgd74dg6nmls6NDZ5yOxJzFSIHoJFAS+aKS5qeGMcAM=";
   };
 
+  patches = lib.optional (lib.versionOlder finalAttrs.version "7.2.0") (fetchpatch {
+    # Merged upstream PR; fixes the issue of rejecting domain names starting with digits
+    # To remove when 7.3 is released (or 7.2.1, but that doesn't seem likely)
+    url = "https://patch-diff.githubusercontent.com/raw/squid-cache/squid/pull/2283.patch";
+    hash = "sha256-HLGmzrAH5y1sFfFnVeeegRihyn+N7csGX9lVqmCDIHc=";
+  });
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     perl
