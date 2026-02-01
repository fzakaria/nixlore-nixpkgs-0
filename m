From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] selinux-python: 3.8.1 -> 3.10
Date: Sun, 01 Feb 2026 03:03:36 +0000
Message-ID: <485821.patch.1d60a0069238@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821/commits/1d60a0069238fc3b7bdd1a946a464eb0fb3b7dc2
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/selinux-python/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/selinux-python/package.nix b/pkgs/by-name/se/selinux-python/package.nix
index a792b7136e5b..786796d3a2fc 100644
--- a/pkgs/by-name/se/selinux-python/package.nix
+++ b/pkgs/by-name/se/selinux-python/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "selinux-python";
-  version = "3.8.1";
+  version = "3.10";
 
   inherit (libsepol) se_url;
 
   src = fetchurl {
     url = "${finalAttrs.se_url}/${finalAttrs.version}/selinux-python-${finalAttrs.version}.tar.gz";
-    hash = "sha256-dJAlv6SqDgCb8//EVdVloY1Ntxz+eWvkQFghcXIGwlo=";
+    hash = "sha256-nQpbafL7zOjlzNjg8X1W9x5gBadWOG+Ps2wx+UJBkaI=";
   };
 
   strictDeps = true;
@@ -82,6 +82,8 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   installCheckPhase = ''
+    runHook preInstallCheck
+
     # Version hasn't changed in 17 years, if it suddenly does these tests deserve to break
     $out/bin/audit2allow --version | grep -Fm1 'audit2allow .1'
     $out/bin/audit2why --version | grep -Fm1 'audit2allow .1'
@@ -96,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Should at least run, even if we can't provide it a policy file and need to provide /dev/zero
     { $out/bin/sepolgen-ifgen-attr-helper test /dev/null 2>&1 || true; } | grep -Fm1 'error(s) encountered' >/dev/null
+
+    runHook postInstallCheck
   '';
 
   meta = {
