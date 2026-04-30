From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh: use --set-default for GH_TELEMETRY env var
Date: Thu, 30 Apr 2026 18:36:42 +0000
Message-ID: <515125.patch.b120931e5797@nixpkgs.nixlore.dev>
In-Reply-To: <515125@nixpkgs.nixlore.dev>
References: <515125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515125/commits/b120931e5797238f36faa9c78c6b15fc540569c2
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index 6cf1ab34b34f..dfb17f621cfc 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -6,7 +6,6 @@
   stdenv,
   testers,
   makeWrapper,
-  enableTelemetry ? false,
 }:
 
 buildGoModule (finalAttrs: {
@@ -38,10 +37,8 @@ buildGoModule (finalAttrs: {
   installPhase = ''
     runHook preInstall
     install -Dm755 bin/gh -t $out/bin
-  ''
-  + lib.optionalString (!enableTelemetry) ''
     wrapProgram $out/bin/gh \
-      --set GH_TELEMETRY false
+      --set-default GH_TELEMETRY false
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installManPage share/man/*/*.[1-9]
