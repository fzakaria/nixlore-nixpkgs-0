From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] gh: use --set-default for GH_TELEMETRY env var
Date: Wed, 27 May 2026 23:44:43 +0000
Message-ID: <525068.patch.bd623dbb5e41@nixpkgs.nixlore.dev>
In-Reply-To: <525068@nixpkgs.nixlore.dev>
References: <525068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525068/commits/bd623dbb5e418717c7704b56edaa284b59b2f6b9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b120931e5797238f36faa9c78c6b15fc540569c2)
---
 pkgs/by-name/gh/gh/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index fae593b8bc79..2dd9cc03dfd4 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -7,7 +7,6 @@
   testers,
   gh,
   makeWrapper,
-  enableTelemetry ? false,
 }:
 
 buildGo126Module rec {
@@ -39,10 +38,8 @@ buildGo126Module rec {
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
