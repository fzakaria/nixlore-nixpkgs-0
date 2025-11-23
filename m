From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oh-my-zsh: Fix pathsToLink type error
Date: Sun, 23 Nov 2025 17:49:09 +0000
Message-ID: <464334.patch.af1153180199@nixpkgs.nixlore.dev>
In-Reply-To: <464334@nixpkgs.nixlore.dev>
References: <464334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464334/commits/af1153180199fe569128a4c1853154ece88620f7
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/oh-my-zsh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/oh-my-zsh.nix b/nixos/modules/programs/zsh/oh-my-zsh.nix
index 77e5a5f18f02..cd9729a22ad6 100644
--- a/nixos/modules/programs/zsh/oh-my-zsh.nix
+++ b/nixos/modules/programs/zsh/oh-my-zsh.nix
@@ -15,7 +15,7 @@ let
       env = pkgs.buildEnv {
         name = "zsh-${name}-env";
         paths = cfg.customPkgs;
-        pathsToLink = "/share/zsh/${dir}";
+        pathsToLink = [ "/share/zsh/${dir}" ];
       };
     in
     {
