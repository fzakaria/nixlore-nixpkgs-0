From: "FlameFlag" <git@ps1.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcdio: fix Darwin build by setting `-std=gnu17`
Date: Sun, 19 Apr 2026 17:02:57 +0000
Message-ID: <511495.patch.afb127a54dda@nixpkgs.nixlore.dev>
In-Reply-To: <511495@nixpkgs.nixlore.dev>
References: <511495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511495/commits/afb127a54ddaf99ae5917529264858b76253b91a
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/NixOS/nixpkgs/issues/511329
---
 pkgs/by-name/li/libcdio/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
index 216b6c889f15..7cfc813cc26b 100644
--- a/pkgs/by-name/li/libcdio/package.nix
+++ b/pkgs/by-name/li/libcdio/package.nix
@@ -49,8 +49,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     (lib.enableFeature withMan "maintainer-mode")
+    "CFLAGS=-std=gnu17"
   ];
 
+  # autoconf 2.73's AM_ICONV "working iconv" runtime probe reports "no" on
+  # Darwin's libiconv; skip it via the cache variable. Refs #511329.
+  preConfigure = ''
+    export am_cv_func_iconv_works=yes
+  '';
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
