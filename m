From: "Steve Walker" <65963536+stevalkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fzf: fix fish integration in nixos/modules/programs/fzf.nix
Date: Thu, 14 Aug 2025 12:58:10 +0000
Message-ID: <433661.patch.b9efb0dc3a55@nixpkgs.nixlore.dev>
In-Reply-To: <433661@nixpkgs.nixlore.dev>
References: <433661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433661/commits/b9efb0dc3a559b861fc7b232990b0ee3bcc6ac35
X-GitHub-Login: stevalkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fzf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
index d4a7f62d45fd..20e9c9910917 100644
--- a/nixos/modules/programs/fzf.nix
+++ b/nixos/modules/programs/fzf.nix
@@ -44,7 +44,7 @@ in
       };
 
       fish.interactiveShellInit = lib.optionalString cfg.keybindings ''
-        source ${pkgs.fzf}/share/fzf/key-bindings.fish
+        source ${pkgs.fzf}/share/fzf/key-bindings.fish && fzf_key_bindings
       '';
     };
   };
