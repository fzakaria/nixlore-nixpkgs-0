From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tzdata: fix unpatched shebang
Date: Thu, 17 Sep 2026 14:01:49 +0000
Message-ID: <564219.patch.ef4cbb9d8408@nixpkgs.nixlore.dev>
In-Reply-To: <564219@nixpkgs.nixlore.dev>
References: <564219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564219/commits/ef4cbb9d840889307a394b453af9a88b3cde1669
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regression after setting strictDeps = true;
---
 pkgs/by-name/tz/tzdata/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index 3cab180bbc02..1d6cb31e1d2b 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   buildPackages,
+  bashNonInteractive,
   postgresql,
 }:
 
@@ -35,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   propagatedBuildOutputs = [ ];
 
+  buildInputs = [ bashNonInteractive ]; # for 'tzselect'
+
   strictDeps = true;
 
   makeFlags = [
