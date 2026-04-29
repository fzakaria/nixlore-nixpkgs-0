From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udunits: fix build
Date: Wed, 29 Apr 2026 07:09:25 +0000
Message-ID: <514667.patch.138fb379c62c@nixpkgs.nixlore.dev>
In-Reply-To: <514667@nixpkgs.nixlore.dev>
References: <514667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514667/commits/138fb379c62cc34788e1aa3d578ad1077869e9ee
X-GitHub-Login: b-rodrigues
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
