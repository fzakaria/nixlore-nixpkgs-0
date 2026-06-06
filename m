From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snixembed: modernize package, add maintainer
Date: Sat, 06 Jun 2026 07:21:13 +0000
Message-ID: <528683.patch.a9f5b0fa4371@nixpkgs.nixlore.dev>
In-Reply-To: <528683@nixpkgs.nixlore.dev>
References: <528683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528683/commits/a9f5b0fa43717857cb8badaeb337341cce71c84f
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snixembed/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snixembed/package.nix b/pkgs/by-name/sn/snixembed/package.nix
index 3b5d7b9548ba..ef3a7a2040a3 100644
--- a/pkgs/by-name/sn/snixembed/package.nix
+++ b/pkgs/by-name/sn/snixembed/package.nix
@@ -3,9 +3,11 @@
   gtk3,
   lib,
   libdbusmenu-gtk3,
+  nix-update-script,
   pkg-config,
   stdenv,
   vala,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "~steef";
     repo = "snixembed";
     rev = finalAttrs.version;
-    sha256 = "sha256-co32Xlklg6KVyi+xEoDJ6TeN28V+wCSx73phwnl/05E=";
+    hash = "sha256-co32Xlklg6KVyi+xEoDJ6TeN28V+wCSx73phwnl/05E=";
   };
 
   nativeBuildInputs = [
@@ -24,20 +26,28 @@ stdenv.mkDerivation (finalAttrs: {
     vala
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   buildInputs = [
     gtk3
     libdbusmenu-gtk3
   ];
 
+  doInstallCheck = true;
+
   makeFlags = [ "PREFIX=$(out)" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Proxy StatusNotifierItems as XEmbedded systemtray-spec icons";
     homepage = "https://git.sr.ht/~steef/snixembed";
     changelog = "https://git.sr.ht/~steef/snixembed/refs/${finalAttrs.version}";
     license = lib.licenses.isc;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      nick-linux
+    ];
     mainProgram = "snixembed";
   };
 })
