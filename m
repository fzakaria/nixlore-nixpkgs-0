From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mockoon: 9.6.1 -> 9.11.0 (#540323)
Date: Mon, 07 Dec 2026 18:38:14 +0000
Message-ID: <598877.patch.89dbc4d578bf@nixpkgs.nixlore.dev>
In-Reply-To: <598877@nixpkgs.nixlore.dev>
References: <598877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598877/commits/89dbc4d578bf557ce7091193392aa4551944d25c
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mo/mockoon/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mo/mockoon/package.nix b/pkgs/by-name/mo/mockoon/package.nix
index fa905d8762b9..652a6414b1d3 100644
--- a/pkgs/by-name/mo/mockoon/package.nix
+++ b/pkgs/by-name/mo/mockoon/package.nix
@@ -6,18 +6,18 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "mockoon";
-  version = "9.6.1";
+  version = "9.11.0";
   src = fetchurl {
     url = "https://github.com/mockoon/mockoon/releases/download/v${finalAttrs.version}/mockoon-${finalAttrs.version}.x86_64.AppImage";
-    hash = "sha256-Y6DmoWGvNp0cvRYgDDMHul5K6CzhiWxMxVTR+W9PE5E=";
+    hash = "sha256-rKWJwWYdnnqu4KoWoqFYjsvhNaB92UGMsjNBGeaarls=";
   };
 
   extraInstallCommands = ''
-    install -Dm 444 ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
+    install -Dm 444 ${finalAttrs.contents}/com.mockoon.app.desktop -t $out/share/applications
     cp -r ${finalAttrs.contents}/usr/share/icons $out/share
 
-    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
+    substituteInPlace $out/share/applications/com.mockoon.app.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
   '';
 
   meta = {
