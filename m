From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xmrig-proxy: 6.24.0 -> 6.27.0
Date: Sun, 29 Nov 2026 18:46:27 +0000
Message-ID: <595170.patch.6160b457fc89@nixpkgs.nixlore.dev>
In-Reply-To: <595170@nixpkgs.nixlore.dev>
References: <595170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595170/commits/6160b457fc89ed393f698675d49dc6371752d7a8
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/xm/xmrig-proxy/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xm/xmrig-proxy/package.nix b/pkgs/by-name/xm/xmrig-proxy/package.nix
index 133f9fde1bd0..1da3411cf165 100644
--- a/pkgs/by-name/xm/xmrig-proxy/package.nix
+++ b/pkgs/by-name/xm/xmrig-proxy/package.nix
@@ -6,17 +6,18 @@
   libuv,
   libmicrohttpd,
   openssl,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmrig-proxy";
-  version = "6.24.0";
+  version = "6.27.0";
 
   src = fetchFromGitHub {
     owner = "xmrig";
     repo = "xmrig-proxy";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-4Kqxf9i5OTplWg72ihTJ4QHvwWC8r73EACErYNZ7wjc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D+DViIrS23jr45D0TchIGlNOBFx1yKXmOeAFM3Iw7Uc=";
   };
 
   postPatch = ''
@@ -45,7 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
+    changelog = "https://github.com/xmrig/xmrig-proxy/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Monero (XMR) Stratum protocol proxy";
     mainProgram = "xmrig-proxy";
     homepage = "https://github.com/xmrig/xmrig-proxy";
