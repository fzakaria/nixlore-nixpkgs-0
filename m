From: "Nils Cremer" <nils.crmr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] veridian: mark as broken on Darwin
Date: Sat, 15 Nov 2025 17:57:51 +0000
Message-ID: <461994.patch.cb5ca4a6d1bd@nixpkgs.nixlore.dev>
In-Reply-To: <461994@nixpkgs.nixlore.dev>
References: <461994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461994/commits/cb5ca4a6d1bd0e289afc106ce249bbe30f7531a8
X-GitHub-Login: nilscrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veridian/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ve/veridian/package.nix b/pkgs/by-name/ve/veridian/package.nix
index 85cdc66221fa..acb578e60ab2 100644
--- a/pkgs/by-name/ve/veridian/package.nix
+++ b/pkgs/by-name/ve/veridian/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  stdenv,
 
   cmake,
   makeWrapper,
@@ -76,5 +77,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/vivekmalneedi/veridian";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.hakan-demirli ];
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
