From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsync: enable tests
Date: Wed, 13 May 2026 08:18:40 +0000
Message-ID: <519689.patch.eeec1cc1d523@nixpkgs.nixlore.dev>
In-Reply-To: <519689@nixpkgs.nixlore.dev>
References: <519689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519689/commits/eeec1cc1d5232e38f91680699d6dd3a98fef2271
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsync/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/zs/zsync/package.nix b/pkgs/by-name/zs/zsync/package.nix
index d7f0fa2a63f8..95a2db88f9e6 100644
--- a/pkgs/by-name/zs/zsync/package.nix
+++ b/pkgs/by-name/zs/zsync/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  perl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
   ];
 
+  doCheck = true;
+
+  nativeCheckInputs = [ perl ];
+
   meta = {
     homepage = "https://github.com/cph6/zsync";
     description = "File distribution system using the rsync algorithm";
