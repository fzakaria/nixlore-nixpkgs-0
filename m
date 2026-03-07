From: "commitmaniac" <201806046+commitmaniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burp: 2.4.0 -> 3.2.0
Date: Sat, 07 Mar 2026 02:35:02 +0000
Message-ID: <497425.patch.3bbe46a3f31b@nixpkgs.nixlore.dev>
In-Reply-To: <497425@nixpkgs.nixlore.dev>
References: <497425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497425/commits/3bbe46a3f31bfb10a5157e3ecdf6dd8c24fc9061
X-GitHub-Login: commitmaniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burp/package.nix | 35 ++++++++++----------------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/bu/burp/package.nix b/pkgs/by-name/bu/burp/package.nix
index 330974ba70b9..ac3d6f974dd4 100644
--- a/pkgs/by-name/bu/burp/package.nix
+++ b/pkgs/by-name/bu/burp/package.nix
@@ -2,65 +2,52 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   pkg-config,
   acl,
   librsync,
   ncurses,
-  openssl_legacy,
+  openssl,
   zlib,
   uthash,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "burp";
-  version = "2.4.0";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "grke";
     repo = "burp";
     tag = finalAttrs.version;
-    hash = "sha256-y6kRd1jD6t+Q6d5t7W9MDuk+m2Iq1THQkP50PJwI7Nc=";
+    hash = "sha256-jZSrHq3dL9Za71E2k4UDTHe10ESAgkBy5bogY2AqtnM=";
   };
 
-  patches = [
-    # Pull upstream fix for ncurses-6.3 support
-    (fetchpatch {
-      name = "ncurses-6.3.patch";
-      url = "https://github.com/grke/burp/commit/1d6c931af7c11f164cf7ad3479781e8f03413496.patch";
-      hash = "sha256-dJn9YhFQWggoqD3hce7F1d5qHYogbPP6+NMqCpVbTpM=";
-    })
-    # Pull upstream fix for backup resuming
-    (fetchpatch {
-      name = "fix-resume.patch";
-      url = "https://github.com/grke/burp/commit/b5ed667f73805b5af9842bb0351f5af95d4d50b3.patch";
-      hash = "sha256-MT9D2thLgV4nT3LsIDHZp8sWQF2GlOENj0nkOQXZKuk=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
-  # use openssl_legacy due to burp-2.4.0 not supporting file encryption with openssl 3.0
-  # replace with 'openssl' once burp-3.x has been declared stable and this package upgraded
+
   buildInputs = [
     librsync
     ncurses
-    openssl_legacy
+    openssl
     zlib
     uthash
   ]
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) acl;
 
-  configureFlags = [ "--localstatedir=/var" ];
+  configureFlags = [
+    "--sysconfdir=/etc/burp"
+    "--localstatedir=/var"
+  ];
 
   installFlags = [ "localstatedir=/tmp" ];
 
   meta = {
-    description = "BackUp and Restore Program";
+    description = "Backup and restore Program";
     homepage = "https://burp.grke.org";
+    changelog = "https://github.com/grke/burp/blob/${finalAttrs.version}/CHANGELOG";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ arjan-s ];
     platforms = lib.platforms.all;
