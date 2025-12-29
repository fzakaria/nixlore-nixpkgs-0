From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dash: set as default shell for /bin/sh
Date: Mon, 29 Dec 2025 03:34:19 +0000
Message-ID: <474951.patch.df084d1547fa@nixpkgs.nixlore.dev>
In-Reply-To: <474951@nixpkgs.nixlore.dev>
References: <474951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474951/commits/df084d1547fafcdc8a15f3d4c46dd1b7340d6c4c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 0623ae6fdaeb..10a090e1a55b 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -222,7 +222,7 @@ in
   config = lib.mkIf cfg.shell.enable {
 
     # Set this here so its enabled only when shell support is enabled
-    environment.binsh = lib.mkDefault "${pkgs.bashInteractive}/bin/sh";
+    environment.binsh = lib.mkDefault "${pkgs.dash}/bin/dash";
 
     # Set session variables in the shell as well. This is usually
     # unnecessary, but it allows changes to session variables to take
