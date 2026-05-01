From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/56] udunits: fix build
Date: Fri, 01 May 2026 21:36:00 +0000
Message-ID: <515623.patch.78a70779c957@nixpkgs.nixlore.dev>
In-Reply-To: <515623@nixpkgs.nixlore.dev>
References: <515623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515623/commits/78a70779c957712c6519bb63276bedb4e74e08e0
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add CFLAGS to configureFlags for udunits
See: https://github.com/NixOS/nixpkgs/issues/511329
---
 pkgs/by-name/ud/udunits/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ud/udunits/package.nix b/pkgs/by-name/ud/udunits/package.nix
index 1356976271fc..d87e75af72dc 100644
--- a/pkgs/by-name/ud/udunits/package.nix
+++ b/pkgs/by-name/ud/udunits/package.nix
@@ -32,6 +32,10 @@ stdenv.mkDerivation {
     expat
   ];
 
+  configureFlags = [
+    "CFLAGS=-std=gnu17"
+  ];
+
   meta = {
     homepage = "https://www.unidata.ucar.edu/software/udunits/";
     description = "C-based package for the programatic handling of units of physical quantities";
