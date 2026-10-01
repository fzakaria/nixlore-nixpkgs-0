From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fzf: add nushell integration
Date: Thu, 01 Oct 2026 08:48:23 +0000
Message-ID: <568948.patch.c2dfd426dde4@nixpkgs.nixlore.dev>
In-Reply-To: <568948@nixpkgs.nixlore.dev>
References: <568948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568948/commits/c2dfd426dde4e0f7580f5523f0ef85c51bf44dc8
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/programs/fzf.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
index 20e9c9910917..53448f698b12 100644
--- a/nixos/modules/programs/fzf.nix
+++ b/nixos/modules/programs/fzf.nix
@@ -46,6 +46,14 @@ in
       fish.interactiveShellInit = lib.optionalString cfg.keybindings ''
         source ${pkgs.fzf}/share/fzf/key-bindings.fish && fzf_key_bindings
       '';
+
+      nushell.interactiveShellInit =
+        lib.optionalString cfg.fuzzyCompletion ''
+          source ${pkgs.fzf}/share/fzf/completion.nu
+        ''
+        + lib.optionalString cfg.keybindings ''
+          source ${pkgs.fzf}/share/fzf/key-bindings.nu
+        '';
     };
   };
 
