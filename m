From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] nixos/binfmt: optionalAttrs for nix.settings config set
Date: Tue, 07 Apr 2026 19:24:18 +0000
Message-ID: <507695.patch.93c9ce766a98@nixpkgs.nixlore.dev>
In-Reply-To: <507695@nixpkgs.nixlore.dev>
References: <507695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507695/commits/93c9ce766a98f5f9a228b7c49373e651201ae7c1
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

binfmt.nix sets nix.settings.extra-platforms, defined in
config/nix.nix.
---
 nixos/modules/system/boot/binfmt.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index c31245352846..d296c4042d35 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -1,6 +1,7 @@
 {
   config,
   lib,
+  options,
   pkgs,
   utils,
   ...
@@ -271,6 +272,8 @@ in
         }
       ) cfg.emulatedSystems
     );
+  }
+  // lib.optionalAttrs (options ? nix.settings) {
     nix.settings = lib.mkIf (cfg.addEmulatedSystemsToNixSandbox && cfg.emulatedSystems != [ ]) {
       extra-platforms =
         cfg.emulatedSystems ++ lib.optional pkgs.stdenv.hostPlatform.isx86_64 "i686-linux";
@@ -286,7 +289,8 @@ in
           map (system: (ruleFor system).interpreterSandboxPath) cfg.emulatedSystems
         );
     };
-
+  }
+  // {
     environment.etc."binfmt.d/nixos.conf".source = builtins.toFile "binfmt_nixos.conf" (
       lib.concatStringsSep "\n" (lib.mapAttrsToList makeBinfmtLine config.boot.binfmt.registrations)
     );
