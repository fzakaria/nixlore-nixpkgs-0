From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/xpra: test that not specifying --xvfb works
Date: Fri, 27 Nov 2026 23:27:39 +0000
Message-ID: <594383.patch.4ba72f09ef4d@nixpkgs.nixlore.dev>
In-Reply-To: <594383@nixpkgs.nixlore.dev>
References: <594383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594383/commits/4ba72f09ef4de9041f3aa11fd5a8409a0a472384
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/xpra.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/xpra.nix b/nixos/tests/xpra.nix
index 44ab9e4ec385..f7d342765bea 100644
--- a/nixos/tests/xpra.nix
+++ b/nixos/tests/xpra.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 {
   name = "xpra";
   meta.maintainers = with lib.maintainers; [ aforemny ];
@@ -14,5 +14,12 @@
     # just before "xpra is ready".
     machine.wait_for_open_port(10000)
     machine.succeed("xpra version --socket-dirs=/run/xpra :0")
+
+    # The display manager passes its own --xvfb.  A server started without one
+    # runs the Xorg command from the package's conf.d instead.
+    machine.succeed("xpra start :1 --socket-dirs=/run/xpra --daemon=yes")
+    machine.wait_until_succeeds("xpra version --socket-dirs=/run/xpra :1")
+    xorg = machine.succeed("pgrep --list-full Xorg")
+    t.assertIn("-config ${pkgs.xpra}/etc/xpra/xorg.conf", xorg)
   '';
 }
