From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] nixos/bash: use 'or false' for completion.enable read
Date: Tue, 07 Apr 2026 18:19:51 +0000
Message-ID: <507676.patch.1c4ec826ef6b@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/1c4ec826ef6b066c98d45512fc2eed397ccdfae3
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bash.nix reads cfg.completion.enable which is defined in
programs/bash/bash-completion.nix.
---
 nixos/modules/programs/bash/bash.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 526f89a00c6a..438f19d35d3d 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -223,7 +223,7 @@ in
 
     users.defaultUserShell = lib.mkDefault pkgs.bashInteractive;
 
-    environment.pathsToLink = lib.optionals cfg.completion.enable [
+    environment.pathsToLink = lib.optionals (cfg.completion.enable or false) [
       "/etc/bash_completion.d"
       "/share/bash-completion"
     ];
