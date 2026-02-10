From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.kmscon: improve term test
Date: Tue, 10 Feb 2026 01:22:43 +0000
Message-ID: <488919.patch.8eee01e4806a@nixpkgs.nixlore.dev>
In-Reply-To: <488919@nixpkgs.nixlore.dev>
References: <488919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488919/commits/8eee01e4806aeec7bcc77f6bdea2e3b6fef739ed
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kmscon.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/kmscon.nix b/nixos/tests/kmscon.nix
index 28f2cdd1c3d3..cb20274c6ece 100644
--- a/nixos/tests/kmscon.nix
+++ b/nixos/tests/kmscon.nix
@@ -33,12 +33,18 @@
 
     with subtest("ensure we can open a tty"):
       machine.wait_for_text("machine login:")
+
       machine.send_chars("alice\n")
       machine.wait_for_text("Password:")
+
       machine.send_chars("foobar\n")
       machine.wait_for_text("alice@machine")
-      machine.send_chars("echo $TERM\n")
-      machine.wait_for_text("xterm-256color")
+
+      machine.send_chars("echo $TERM | tee /tmp/term.txt\n")
+      machine.wait_until_succeeds("test -s /tmp/term.txt")
+      term = machine.succeed("cat /tmp/term.txt").strip()
+      assert term == "xterm-256color", f"Unexpected TERM value: {term!r}"
+
       machine.screenshot("tty.png")
   '';
 }
