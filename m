From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] appcleaner: remove __MACOSX from output
Date: Wed, 11 Nov 2026 20:32:57 +0000
Message-ID: <586894.patch.941fe351a507@nixpkgs.nixlore.dev>
In-Reply-To: <586894@nixpkgs.nixlore.dev>
References: <586894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586894/commits/941fe351a50705c349dfe4b858ca08ec98bdadbc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ap/appcleaner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/appcleaner/package.nix b/pkgs/by-name/ap/appcleaner/package.nix
index 75e2c73e5046..9e2bff07aa55 100644
--- a/pkgs/by-name/ap/appcleaner/package.nix
+++ b/pkgs/by-name/ap/appcleaner/package.nix
@@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/Applications
-    unzip -d $out/Applications $src
+    unzip -d $out/Applications $src -x '__MACOSX/*'
 
     runHook postInstall
   '';
