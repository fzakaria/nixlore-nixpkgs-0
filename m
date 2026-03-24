From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/getty: revert overzealous assertion
Date: Tue, 24 Mar 2026 07:54:47 +0000
Message-ID: <502957.patch.a5635ffcb728@nixpkgs.nixlore.dev>
In-Reply-To: <502957@nixpkgs.nixlore.dev>
References: <502957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502957/commits/a5635ffcb72893ed7b02151e7cfd4db0ab95a5db
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not true that autoLoginUser has no effect when loginOptions is
set.  Partial revert of be703cf473ba ("nixos/kmscon: run agetty under
kmscon").
---
 nixos/modules/services/ttys/getty.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
index 73db27519aa5..01d2858602b6 100644
--- a/nixos/modules/services/ttys/getty.nix
+++ b/nixos/modules/services/ttys/getty.nix
@@ -132,12 +132,6 @@ in
   ###### implementation
 
   config = mkIf config.console.enable {
-    assertions = [
-      {
-        assertion = cfg.loginOptions != null -> cfg.autologinUser == null;
-        message = "services.getty.autoLoginUser has no effect when services.getty.loginOptions is set.";
-      }
-    ];
     # Note: this is set here rather than up there so that changing
     # nixos.label would not rebuild manual pages
     services.getty.greetingLine = mkDefault ''<<< Welcome to ${config.system.nixos.distroName} ${config.system.nixos.label} (\m) - \l >>>'';
