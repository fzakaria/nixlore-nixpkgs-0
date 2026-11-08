From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] selinux-python: 3.10 -> 3.11
Date: Sun, 08 Nov 2026 07:58:02 +0000
Message-ID: <584854.patch.c39b42e6b770@nixpkgs.nixlore.dev>
In-Reply-To: <584854@nixpkgs.nixlore.dev>
References: <584854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584854/commits/c39b42e6b7706825a7266c82c87e6bc2df54fcc5
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/selinux-python/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/selinux-python/package.nix b/pkgs/by-name/se/selinux-python/package.nix
index e40c121ddb9d..d49b2e5937ec 100644
--- a/pkgs/by-name/se/selinux-python/package.nix
+++ b/pkgs/by-name/se/selinux-python/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "selinux-python";
-  version = "3.10";
+  version = "3.11";
 
   inherit (libsepol) se_url;
 
   src = fetchurl {
     url = "${finalAttrs.se_url}/${finalAttrs.version}/selinux-python-${finalAttrs.version}.tar.gz";
-    hash = "sha256-nQpbafL7zOjlzNjg8X1W9x5gBadWOG+Ps2wx+UJBkaI=";
+    hash = "sha256-+FTX/meYHYDGEgZ+l8GAT2QanfzKLTi66z7+UreHU5g=";
   };
 
   strictDeps = true;
@@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     selinuxPython3
     python3.pkgs.wrapPython
+    python3.pkgs.build
     gettext
   ];
 
