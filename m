From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] lsof: runHook
Date: Thu, 30 Jul 2026 23:36:32 +0000
Message-ID: <547587.patch.738d823ea548@nixpkgs.nixlore.dev>
In-Reply-To: <547587@nixpkgs.nixlore.dev>
References: <547587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547587/commits/738d823ea5484cd8e01f44e118c7a474f481aa49
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not change the output (modulo path)
---
 pkgs/by-name/ls/lsof/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ls/lsof/package.nix b/pkgs/by-name/ls/lsof/package.nix
index f7b2c716a141..5395ee475e0f 100644
--- a/pkgs/by-name/ls/lsof/package.nix
+++ b/pkgs/by-name/ls/lsof/package.nix
@@ -64,7 +64,11 @@ stdenv.mkDerivation (finalAttrs: {
       linuxFlags = lib.optionalString stdenv.hostPlatform.isLinux "LINUX_CONF_CC=$CC_FOR_BUILD";
       freebsdFlags = lib.optionalString stdenv.hostPlatform.isFreeBSD "FREEBSD_SYS=${freebsd.sys.src}/sys";
     in
-    "${genericFlags} ${linuxFlags} ${freebsdFlags} ./Configure -n ${dialect}";
+    ''
+      runHook preConfigure
+      ${genericFlags} ${linuxFlags} ${freebsdFlags} ./Configure -n ${dialect}
+      runHook postConfigure
+    '';
 
   preBuild = ''
     for filepath in $(find dialects/${dialect} -type f); do
@@ -76,14 +80,19 @@ stdenv.mkDerivation (finalAttrs: {
     nuke-refs version.h
   '';
 
-  installPhase = ''
+  preInstall = ''
     # Fix references from man page https://github.com/lsof-org/lsof/issues/66
     substituteInPlace Lsof.8 \
       --replace ".so ./00DIALECTS" "" \
       --replace ".so ./version" ".ds VN ${finalAttrs.version}"
+  '';
+
+  installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin $out/man/man8
     cp Lsof.8 $out/man/man8/lsof.8
     cp lsof $out/bin
+    runHook postInstall
   '';
 
   meta = {
