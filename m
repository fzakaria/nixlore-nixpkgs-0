From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stage-1/secrets: Fix source values
Date: Fri, 20 Mar 2026 18:37:08 +0000
Message-ID: <501701.patch.0b0b08da608e@nixpkgs.nixlore.dev>
In-Reply-To: <501701@nixpkgs.nixlore.dev>
References: <501701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501701/commits/0b0b08da608e9e5827333842951bf232b67719e5
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paths should not be copied, and nulls should become the dest.

Fixes #493445
---
 nixos/modules/system/boot/stage-1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 21137a5790ff..fd21bbb20116 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -731,7 +731,7 @@ in
             config = {
               generateSecretCommand = lib.mkIf (config.source != null) (
                 pkgs.writeShellScript "copy-secret" ''
-                  cp -Lr ${config.source} "$out"
+                  cp -Lr ${toString config.source} "$out"
                 ''
               );
             };
@@ -876,7 +876,7 @@ in
       # The legacy boot.initrd.secrets option didn't type-check the attr
       # names, so we need to optionally prepend a slash.
       name = "${lib.optionalString (!lib.hasPrefix "/" dest) "/"}${dest}";
-      value.source = if dest != null then source else dest;
+      value.source = if source != null then source else dest;
     }) config.boot.initrd.secrets;
 
     system.build = mkMerge [
