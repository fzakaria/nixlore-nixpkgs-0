From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsecurelock: parameterize build
Date: Sat, 28 Mar 2026 17:30:24 +0000
Message-ID: <504428.patch.9c275693e973@nixpkgs.nixlore.dev>
In-Reply-To: <504428@nixpkgs.nixlore.dev>
References: <504428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504428/commits/9c275693e973e1b87ca674db3366bd63a405c37e
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xsecurelock/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xs/xsecurelock/package.nix b/pkgs/by-name/xs/xsecurelock/package.nix
index 6b5953562769..beb5a7f835c8 100644
--- a/pkgs/by-name/xs/xsecurelock/package.nix
+++ b/pkgs/by-name/xs/xsecurelock/package.nix
@@ -14,9 +14,14 @@
   pam,
   apacheHttpd,
   pamtester,
-  xscreensaver,
   coreutils,
   makeWrapper,
+
+  # boolean flags
+  withXscreensaver ? true,
+  xscreensaver ? null,
+  withDocs ? false,
+  pandoc ? null,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     pkg-config
     makeWrapper
+  ]
+  ++ lib.optionals withDocs [
+    pandoc
   ];
 
   buildInputs = [
@@ -51,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--with-pam-service-name=login"
+  ]
+  ++ lib.optionals withXscreensaver [
     "--with-xscreensaver=${xscreensaver}/libexec/xscreensaver"
   ];
 
