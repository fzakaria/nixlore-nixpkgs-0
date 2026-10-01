From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pay-respects: add nushell integration
Date: Thu, 01 Oct 2026 08:48:20 +0000
Message-ID: <568947.patch.7aff01d40ea5@nixpkgs.nixlore.dev>
In-Reply-To: <568947@nixpkgs.nixlore.dev>
References: <568947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568947/commits/7aff01d40ea5f2731404d0fd1c2a86da0860a0fe
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/programs/pay-respects.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/programs/pay-respects.nix b/nixos/modules/programs/pay-respects.nix
index b8fc8e374936..966bfe0acc05 100644
--- a/nixos/modules/programs/pay-respects.nix
+++ b/nixos/modules/programs/pay-respects.nix
@@ -186,6 +186,13 @@ in
     programs = {
       bash.interactiveShellInit = initScript "bash";
       fish.interactiveShellInit = optionalString config.programs.fish.enable (initScript "fish");
+      nushell.interactiveShellInit = optionalString config.programs.nushell.enable ''
+        source ${
+          pkgs.runCommand "pay-respects-nushell-config.nu" { } ''
+            ${getExe finalPackage} nushell --alias ${cfg.alias} > "$out"
+          ''
+        }
+      '';
       zsh.interactiveShellInit = optionalString config.programs.zsh.enable (initScript "zsh");
     };
   };
