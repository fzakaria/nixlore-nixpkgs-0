From: =?utf-8?q?Alice_=E2=9C=A8=F0=9F=8C=99_Luna?= <alice@liquidnya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] app2unit: fix missing runtime dependency
Date: Fri, 23 Jan 2026 22:27:55 +0000
Message-ID: <483200.patch.486e25b9a4e1@nixpkgs.nixlore.dev>
In-Reply-To: <483200@nixpkgs.nixlore.dev>
References: <483200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483200/commits/486e25b9a4e149af8409de2abb0bb5f3c489df29
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The runtime dependency of xdg-terminal-exec is missing from app2unit.
This commit replaces `xdg-terminal-exec` with the nix store path of the xdg-terminal-exec executable. This makes it possible to run terminal applications with app2unit without having to install xdg-terminal-exec as well.
---
 pkgs/by-name/ap/app2unit/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/app2unit/package.nix b/pkgs/by-name/ap/app2unit/package.nix
index 904eb912f24d..eb59854c460f 100644
--- a/pkgs/by-name/ap/app2unit/package.nix
+++ b/pkgs/by-name/ap/app2unit/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   dash,
+  xdg-terminal-exec,
   scdoc,
   fetchFromGitHub,
   nix-update-script,
@@ -48,7 +49,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontPatchShebangs = true;
   postFixup = ''
     substituteInPlace $out/bin/app2unit \
-      --replace-fail '#!/bin/sh' '#!${lib.getExe dash}'
+      --replace-fail '#!/bin/sh' '#!${lib.getExe dash}' \
+      --replace-fail 'A2U__TERMINAL_HANDLER=xdg-terminal-exec' \
+                     'A2U__TERMINAL_HANDLER=${lib.getExe xdg-terminal-exec}'
   '';
 
   meta = {
