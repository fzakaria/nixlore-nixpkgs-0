From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/36] linuxdoc-tools: move env variable(s) into env for structuredAttrs
Date: Thu, 12 Feb 2026 10:22:08 +0000
Message-ID: <489749.patch.fbf19ca5fa9a@nixpkgs.nixlore.dev>
In-Reply-To: <489749@nixpkgs.nixlore.dev>
References: <489749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489749/commits/fbf19ca5fa9a428812b6442e0ee1cb13439dae36
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linuxdoc-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linuxdoc-tools/package.nix b/pkgs/by-name/li/linuxdoc-tools/package.nix
index 7d3feb00d414..45cd774c6d00 100644
--- a/pkgs/by-name/li/linuxdoc-tools/package.nix
+++ b/pkgs/by-name/li/linuxdoc-tools/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     ("--enable-docs=txt info lyx html rtf" + lib.optionalString withLatex " pdf")
   ];
 
-  LEX = "flex";
+  env.LEX = "flex";
 
   postInstall = ''
     wrapProgram $out/bin/linuxdoc \
