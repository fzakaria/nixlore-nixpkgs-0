From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] frugally-deep: fix updateScript call
Date: Wed, 18 Nov 2026 18:18:59 +0000
Message-ID: <590018.patch.00f97413429c@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/00f97413429c954ff3861848d6171e7eb9d1da6a
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

passthru.updateScript was the gitUpdater function itself, not a call of it, so the bot fails with "cannot coerce a set to a string" before it can run anything. Call it, with rev-prefix = "v" for the v-prefixed tags. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/fr/frugally-deep/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frugally-deep/package.nix b/pkgs/by-name/fr/frugally-deep/package.nix
index 900bbb1b3995..3c0016516808 100644
--- a/pkgs/by-name/fr/frugally-deep/package.nix
+++ b/pkgs/by-name/fr/frugally-deep/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
       {
         frugally-deep = finalAttrs.finalPackage;
       };
-  passthru.updateScript = gitUpdater;
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
     description = "Header-only library for using Keras (TensorFlow) models in C++";
