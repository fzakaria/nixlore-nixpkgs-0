From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgmatic: improve checks
Date: Mon, 21 Sep 2026 02:29:03 +0000
Message-ID: <565397.patch.fcbee82b5bde@nixpkgs.nixlore.dev>
In-Reply-To: <565397@nixpkgs.nixlore.dev>
References: <565397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565397/commits/fcbee82b5bdeffdfc0b88feba3121d5afa44811e
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use `pkgs.runCommand` instead of `pkgs.runCommandCC` to minimize dependencies
- pass borgmatic executable via `nativeBuildInputs` to allow for cross-compiling
- pass config file to validate as an input to `runCommand`
---
 nixos/modules/services/backup/borgmatic.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index d2d2bcbd7f84..d23ecc2cbdde 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -174,10 +174,15 @@ in
         ) cfg.configurations;
       borgmaticCheck =
         name: f:
-        pkgs.runCommandCC "${name} validation" { } ''
-          ${pkgs.borgmatic}/bin/borgmatic -c ${f.source} config validate
-          touch $out
-        '';
+        pkgs.runCommand "${name} validation"
+          {
+            configFile = f.source;
+            nativeBuildInputs = [ pkgs.borgmatic ];
+          }
+          ''
+            borgmatic -c "$configFile" config validate > /dev/null
+            touch "$out"
+          '';
     in
     lib.mkIf cfg.enable {
 
