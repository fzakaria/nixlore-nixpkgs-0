From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] unbound: disable libevent on MinGW
Date: Sat, 03 Jan 2026 16:07:39 +0000
Message-ID: <476638.patch.834a7bb0abaa@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/834a7bb0abaa8c065985126dc243cda54ab2f2c3
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unbound's libevent integration does not build cleanly on MinGW due to callback signature mismatches.

MSYS2 disables libevent for mingw-w64-unbound; do the same on MinGW:
- Drop libevent from inputs
- Use --with-libevent=no
- Skip unbound-event-install

Reference: MSYS2 mingw-w64-unbound packaging.
---
 pkgs/by-name/un/unbound/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index dc8c7879d523..a2a2dbba3d2a 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -59,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "unbound";
   version = "1.24.2";
 
+  isMinGW = stdenv.hostPlatform.isMinGW;
+
   src = fetchFromGitHub {
     owner = "NLnetLabs";
     repo = "unbound";
@@ -86,8 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     nettle
     expat
-    libevent
   ]
+  ++ lib.optionals (!finalAttrs.isMinGW) [ libevent ]
   ++ lib.optionals withSystemd [ systemd ]
   ++ lib.optionals withDoH [ libnghttp2 ]
   ++ lib.optionals withPythonModule [ python ];
@@ -97,7 +99,9 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--with-ssl=${openssl.dev}"
     "--with-libexpat=${expat.dev}"
-    "--with-libevent=${libevent.dev}"
+    # MSYS2 disables libevent for mingw-w64-unbound:
+    # - fix-nixpkgs/MINGW-packages/mingw-w64-unbound/PKGBUILD
+    (if finalAttrs.isMinGW then "--with-libevent=no" else "--with-libevent=${libevent.dev}")
     "--localstatedir=/var"
     "--sysconfdir=/etc"
     "--sbindir=\${out}/bin"
@@ -167,9 +171,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   installFlags = [ "configfile=\${out}/etc/unbound/unbound.conf" ];
 
-  postInstall = ''
-    make unbound-event-install
-  ''
+  postInstall =
+    lib.optionalString (!finalAttrs.isMinGW) ''
+      make unbound-event-install
+    ''
   + lib.optionalString withMakeWrapper ''
     wrapProgram $out/bin/unbound-control-setup \
       --prefix PATH : ${lib.makeBinPath [ openssl ]}
