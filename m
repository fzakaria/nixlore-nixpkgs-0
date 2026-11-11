From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ppp: 2.5.4 -> 2.5.5
Date: Wed, 11 Nov 2026 21:24:48 +0000
Message-ID: <586910.patch.9efc7128cd72@nixpkgs.nixlore.dev>
In-Reply-To: <586910@nixpkgs.nixlore.dev>
References: <586910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586910/commits/9efc7128cd72efa2439358a810cfcb22396685b7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ppp-project/ppp/releases/tag/v2.5.5

Restricts the chap-secrets permission to 0600 due to hardened security
requirements:

> Can't use /etc/ppp/chap-secrets: secret file has world and/or group access
---
 nixos/tests/pppd.nix            | 2 +-
 pkgs/by-name/pp/ppp/package.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/pppd.nix b/nixos/tests/pppd.nix
index 346fd062fc99..9f28189c2fad 100644
--- a/nixos/tests/pppd.nix
+++ b/nixos/tests/pppd.nix
@@ -1,7 +1,7 @@
 let
   chap-secrets = {
     text = ''"flynn" * "reindeerflotilla" *'';
-    mode = "0640";
+    mode = "0600";
   };
 in
 { pkgs, ... }:
diff --git a/pkgs/by-name/pp/ppp/package.nix b/pkgs/by-name/pp/ppp/package.nix
index f3d64d11b136..a31fb6458b3f 100644
--- a/pkgs/by-name/pp/ppp/package.nix
+++ b/pkgs/by-name/pp/ppp/package.nix
@@ -2,7 +2,6 @@
   autoreconfHook,
   bash,
   fetchFromGitHub,
-  fetchpatch,
   gitUpdater,
   lib,
   libpcap,
@@ -17,14 +16,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.5.4";
   pname = "ppp";
+  version = "2.5.5";
 
   src = fetchFromGitHub {
     owner = "ppp-project";
     repo = "ppp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UPYWsu6yEWRZ7SwFjINF4xbK/gmSvNEEC1vw7wfXsn8=";
+    hash = "sha256-Ny1To4tzfqUT13jMVgKuW36tjMB07bKDFUV+sLdOobM=";
   };
 
   configureFlags = [
@@ -89,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    changelog = "https://github.com/ppp-project/ppp/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://ppp.samba.org";
     description = "Point-to-point implementation to provide Internet connections over serial lines";
     license = with lib.licenses; [
