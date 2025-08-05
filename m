From: "ZhiZe-ZG" <75554862+ZhiZe-ZG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update description and example of users.users.<name>.shell in users-groups.nix
Date: Tue, 05 Aug 2025 02:12:44 +0000
Message-ID: <431072.patch.47a1b8d9902d@nixpkgs.nixlore.dev>
In-Reply-To: <431072@nixpkgs.nixlore.dev>
References: <431072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431072/commits/47a1b8d9902dd261f1c6bf8210d06442f16cf654
X-GitHub-Login: ZhiZe-ZG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is not a `bashInteractive` package in pkgs any more. So replace all `bashInteractive` with `bash`
---
 nixos/modules/config/users-groups.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 59f1b44483df..253ee787c462 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -262,10 +262,10 @@ let
           type = types.nullOr (types.either types.shellPackage (types.passwdEntry types.path));
           default = pkgs.shadow;
           defaultText = literalExpression "pkgs.shadow";
-          example = literalExpression "pkgs.bashInteractive";
+          example = literalExpression "pkgs.bash";
           description = ''
             The path to the user's shell. Can use shell derivations,
-            like `pkgs.bashInteractive`. Don’t
+            like `pkgs.bash`. Don’t
             forget to enable your shell in
             `programs` if necessary,
             like `programs.zsh.enable = true;`.
