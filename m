From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] ob-xf: fix updateScript to strip the v tag prefix
Date: Wed, 18 Nov 2026 18:18:54 +0000
Message-ID: <590018.patch.7aa375d4c17a@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/7aa375d4c17aee5117b1f1d96a68e741239ca2c2
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tags carry a prefix (v1.0.3) but gitUpdater defaults to no prefix, so it keeps no tag (it only keeps tags that start with a digit) and the update script exits 1. Pass rev-prefix = "v". No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/ob/ob-xf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/ob-xf/package.nix b/pkgs/by-name/ob/ob-xf/package.nix
index cd4ee53d22a3..a3207100e52f 100644
--- a/pkgs/by-name/ob/ob-xf/package.nix
+++ b/pkgs/by-name/ob/ob-xf/package.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
     description = "Virtual analog synthesizer plug-in inspired by the Oberheim OB-X";
