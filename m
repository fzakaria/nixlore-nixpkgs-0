From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] uwimap: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:57 +0000
Message-ID: <598343.patch.bef9692b85a8@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/bef9692b85a8b55bd5fd119c26969e0d08d7364a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uw/uwimap/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/uw/uwimap/package.nix b/pkgs/by-name/uw/uwimap/package.nix
index ff296ef4b24a..d14ce8e42c78 100644
--- a/pkgs/by-name/uw/uwimap/package.nix
+++ b/pkgs/by-name/uw/uwimap/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchpatch,
+  bashNonInteractive,
   pam,
   openssl,
   libkrb5,
@@ -26,7 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "format" ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebangs of an and ua
     openssl
     (if stdenv.hostPlatform.isDarwin then libkrb5 else pam) # Matches the make target.
   ];
