From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "nixos/test/login: Fix uaccess test."
Date: Mon, 20 Oct 2025 04:48:29 +0000
Message-ID: <453713.patch.c602300fc733@nixpkgs.nixlore.dev>
In-Reply-To: <453713@nixpkgs.nixlore.dev>
References: <453713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453713/commits/c602300fc733e069d981438db00f3a4fb8d46f34
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 67e1598f9133bfa73e6641dd37607d14b7cfc993.
---
 nixos/tests/login.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/login.nix b/nixos/tests/login.nix
index ab80b8aaabf0..bd0d3b7bc005 100644
--- a/nixos/tests/login.nix
+++ b/nixos/tests/login.nix
@@ -48,13 +48,12 @@
         machine.wait_for_file("/home/alice/done")
 
     with subtest("Systemd gives and removes device ownership as needed"):
-        # Change back to /dev/snd/timer after systemd-258.1
-        machine.succeed("getfacl /dev/dri/card0 | grep -q alice")
+        machine.succeed("getfacl /dev/snd/timer | grep -q alice")
         machine.send_key("alt-f1")
         machine.wait_until_succeeds("[ $(fgconsole) = 1 ]")
-        machine.fail("getfacl /dev/dri/card0 | grep -q alice")
+        machine.fail("getfacl /dev/snd/timer | grep -q alice")
         machine.succeed("chvt 2")
-        machine.wait_until_succeeds("getfacl /dev/dri/card0 | grep -q alice")
+        machine.wait_until_succeeds("getfacl /dev/snd/timer | grep -q alice")
 
     with subtest("Virtual console logout"):
         machine.send_chars("exit\n")
