From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] xkeyboard-config: fix updateScript to strip the xkeyboard-config- tag prefix
Date: Wed, 18 Nov 2026 18:18:58 +0000
Message-ID: <590018.patch.00139e2ac093@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/00139e2ac09333279118ab411eef55418918adf1
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tags carry a prefix (xkeyboard-config-2.49) but gitUpdater defaults to no prefix, so it keeps no tag (it only keeps tags that start with a digit) and the update script exits 1. Pass rev-prefix = "xkeyboard-config-". No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/xk/xkeyboard-config/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xk/xkeyboard-config/package.nix b/pkgs/by-name/xk/xkeyboard-config/package.nix
index a3f53e8236ea..08060f7f490e 100644
--- a/pkgs/by-name/xk/xkeyboard-config/package.nix
+++ b/pkgs/by-name/xk/xkeyboard-config/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = gitUpdater { rev-prefix = "xkeyboard-config-"; };
   };
 
   __structuredAttrs = true;
