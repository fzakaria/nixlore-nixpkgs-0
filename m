From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/systemd-coredump: Fix test
Date: Sun, 15 Mar 2026 03:56:31 +0000
Message-ID: <499981.patch.068ffa6039f5@nixpkgs.nixlore.dev>
In-Reply-To: <499981@nixpkgs.nixlore.dev>
References: <499981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499981/commits/068ffa6039f537f0bca91b82ac77b6bbaae1769c
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1ee2f0b0caeb0c126858307db96edd15ea1c64d8 broke this test because now
the core file has the PID in the name, even when systemd-coredump is
disabled.
---
 nixos/tests/systemd-coredump.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/systemd-coredump.nix b/nixos/tests/systemd-coredump.nix
index 085e23f35ede..9ab7555279d1 100644
--- a/nixos/tests/systemd-coredump.nix
+++ b/nixos/tests/systemd-coredump.nix
@@ -37,10 +37,10 @@ in
       machine1.wait_for_unit("systemd-coredump.socket")
       machine1.systemctl("start crasher");
       machine1.wait_until_succeeds("coredumpctl list | grep crasher", timeout=10)
-      machine1.fail("stat /var/lib/crasher/core")
+      machine1.fail("stat /var/lib/crasher/core*")
 
     with subtest("systemd-coredump disabled"):
       machine2.systemctl("start crasher");
-      machine2.wait_until_succeeds("stat /var/lib/crasher/core", timeout=10)
+      machine2.wait_until_succeeds("stat /var/lib/crasher/core*", timeout=10)
   '';
 }
