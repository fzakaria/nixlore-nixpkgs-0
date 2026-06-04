From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kmscon: disable libseat by default
Date: Thu, 04 Jun 2026 20:33:57 +0000
Message-ID: <528118.patch.4cf9b0aed347@nixpkgs.nixlore.dev>
In-Reply-To: <528118@nixpkgs.nixlore.dev>
References: <528118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528118/commits/4cf9b0aed347f5d256d046a418b402b045053612
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes follow the defaults in kmscon 10.0.1.

libseat still has some issues. It breaks kmscon-launch-gui and causes #528069.
---
 nixos/modules/services/ttys/kmscon.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index 48ed7f242813..9ae608eb5f5d 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -110,15 +110,7 @@ in
             ]);
           options = {
             hwaccel = mkEnableOption "use hardware acceleration for rendering";
-            libseat = mkOption {
-              type = types.bool;
-              default = true;
-              description = ''
-                Whether to use libseat for session management.
-                This is the default for kmscon newer than 10.0.0 and prevents
-                launching another GUI from kmscon by `kmscon-launch-gui`.
-              '';
-            };
+            libseat = mkEnableOption "use libseat for seat management";
           };
         };
       };
@@ -171,7 +163,7 @@ in
           "" # override upstream default with an empty ExecStart
           (builtins.concatStringsSep " " (
             [
-              "${cfg.package}/bin/kmscon"
+              (lib.getExe cfg.package)
               "--configdir"
               configDir
               "--vt=%I"
