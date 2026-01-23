From: =?utf-8?q?Alice_=E2=9C=A8=F0=9F=8C=99_Luna?= <alice@liquidnya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] app2unit: add withTerminalSupport argument
Date: Fri, 23 Jan 2026 22:27:56 +0000
Message-ID: <483200.patch.9b8b026dce8c@nixpkgs.nixlore.dev>
In-Reply-To: <483200@nixpkgs.nixlore.dev>
References: <483200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483200/commits/9b8b026dce8c7abe351ed53527261833944731d5
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/app2unit/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/app2unit/package.nix b/pkgs/by-name/ap/app2unit/package.nix
index eb59854c460f..50b674b257c7 100644
--- a/pkgs/by-name/ap/app2unit/package.nix
+++ b/pkgs/by-name/ap/app2unit/package.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   nix-update-script,
   installShellFiles,
+  withTerminalSupport ? true,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "app2unit";
@@ -49,7 +50,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontPatchShebangs = true;
   postFixup = ''
     substituteInPlace $out/bin/app2unit \
-      --replace-fail '#!/bin/sh' '#!${lib.getExe dash}' \
+      --replace-fail '#!/bin/sh' '#!${lib.getExe dash}'
+  ''
+  + lib.optionalString withTerminalSupport ''
+    substituteInPlace $out/bin/app2unit \
       --replace-fail 'A2U__TERMINAL_HANDLER=xdg-terminal-exec' \
                      'A2U__TERMINAL_HANDLER=${lib.getExe xdg-terminal-exec}'
   '';
