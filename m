From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vsmartcard-vpcd: add missing wrapPythonPrograms
Date: Tue, 21 Apr 2026 16:21:35 +0000
Message-ID: <512132.patch.13ea73de627d@nixpkgs.nixlore.dev>
In-Reply-To: <512132@nixpkgs.nixlore.dev>
References: <512132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512132/commits/13ea73de627d8c2d04e19ab8ba997668ff1f10ab
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes this issue:

  $ vicc
  Traceback (most recent call last):
    File "/run/current-system/sw/bin/vicc", line 116, in <module>
      from virtualsmartcard.VirtualSmartcard import VirtualICC
  ModuleNotFoundError: No module named 'virtualsmartcard'
---
 pkgs/by-name/vs/vsmartcard-vpcd/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/vs/vsmartcard-vpcd/package.nix b/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
index 6ac2a3f67935..b85ec94a6ac3 100644
--- a/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
+++ b/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
@@ -8,6 +8,7 @@
   pcsclite,
   qrencode,
   python3,
+  python3Packages,
   help2man,
 }:
 
@@ -28,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     libtool
     pkg-config
+    python3Packages.wrapPython
     help2man
   ];
 
@@ -47,6 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = lib.optional stdenv.hostPlatform.isDarwin "--enable-infoplist";
 
+  postFixup = ''
+    wrapPythonPrograms
+  '';
+
   meta = {
     description = "Emulates a smart card and makes it accessible through PC/SC";
     homepage = "http://frankmorgner.github.io/vsmartcard/virtualsmartcard/README.html";
