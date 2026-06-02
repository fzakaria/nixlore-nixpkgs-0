From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zsh: use absolute path to hostname binary
Date: Tue, 02 Jun 2026 13:53:08 +0000
Message-ID: <527145.patch.c9aa87bde005@nixpkgs.nixlore.dev>
In-Reply-To: <527145@nixpkgs.nixlore.dev>
References: <527145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527145/commits/c9aa87bde005650869888f51c55d104a46f5f640
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 02a1c3a21a71..abaaed73d95f 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -278,7 +278,7 @@ in
       ''}
 
       # Determine current fqdn hostname
-      HOST=$(hostname --fqdn)
+      HOST=$(${lib.getExe pkgs.unixtools.hostname} --fqdn)
 
       # Setup command line history.
       # Don't export these, otherwise other shells (bash) will try to use same HISTFILE.
