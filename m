From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] taskserver: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:26:57 +0000
Message-ID: <600701.patch.ee15f9cc4a5e@nixpkgs.nixlore.dev>
In-Reply-To: <600701@nixpkgs.nixlore.dev>
References: <600701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600701/commits/ee15f9cc4a5ea1d15372abe4804041da5348a336
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskserver/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ta/taskserver/package.nix b/pkgs/by-name/ta/taskserver/package.nix
index 615c1fb70166..59f41746d38f 100644
--- a/pkgs/by-name/ta/taskserver/package.nix
+++ b/pkgs/by-name/ta/taskserver/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   cmake,
+  bashNonInteractive,
   libuuid,
   gnutls,
   makeWrapper,
@@ -42,7 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "cmake_policy(SET CMP0037 OLD)" ""
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebangs of taskdctl and the pki scripts
     libuuid
     gnutls
   ];
