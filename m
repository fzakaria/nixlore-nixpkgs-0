From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/ringboard: add some slight delays between keypresses
Date: Sun, 16 Nov 2025 08:22:43 +0000
Message-ID: <462163.patch.4ac0b857fb4d@nixpkgs.nixlore.dev>
In-Reply-To: <462163@nixpkgs.nixlore.dev>
References: <462163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462163/commits/4ac0b857fb4db229780bf02cdede9276c26e734a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ringboard.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/ringboard.nix b/nixos/tests/ringboard.nix
index b1072d9f3267..96dc759fbf29 100644
--- a/nixos/tests/ringboard.nix
+++ b/nixos/tests/ringboard.nix
@@ -43,10 +43,12 @@
 
       with subtest("Ensure clipboard is monitored"):
         with gedit_running: # type: ignore[union-attr]
-          machine.send_chars("Hello world!")
+          machine.send_chars("Hello world!", delay=0.1)
+          machine.sleep(1)
           machine.send_key("ctrl-a")
+          machine.sleep(1)
           machine.send_key("ctrl-c")
-          machine.wait_for_console_text("Small selection transfer complete")
-          machine.succeed("su - '${user}' -c 'ringboard search Hello | grep world!'")
+        machine.wait_until_succeeds("su - '${user}' -c 'journalctl --user -u ringboard-listener.service --grep \'Small selection transfer complete\'''", timeout=60)
+        machine.succeed("su - '${user}' -c 'ringboard search Hello | grep world!'")
     '';
 }
