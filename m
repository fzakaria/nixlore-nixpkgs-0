From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/terminal-emulators: Kill mlterm
Date: Thu, 27 Nov 2025 15:00:27 +0000
Message-ID: <465635.patch.3ab214532570@nixpkgs.nixlore.dev>
In-Reply-To: <465635@nixpkgs.nixlore.dev>
References: <465635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465635/commits/3ab214532570a91a2a744fdddbb9fa441e0cbb7d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without any investigation hopefully this can make the
mlterm test less flaky.

(cherry picked from commit dbb6bf91db3d530b4008e42429149845d841d98e)
---
 nixos/tests/terminal-emulators.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index 4da365954e3f..3f745b21f873 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -65,6 +65,7 @@ let
     mate-terminal.cmd = "SHELL=$command mate-terminal --disable-factory"; # factory mode uses dbus, and we don't have a proper dbus session set up
 
     mlterm.pkg = p: p.mlterm;
+    mlterm.kill = true;
 
     qterminal.pkg = p: p.lxqt.qterminal;
     qterminal.kill = true;
