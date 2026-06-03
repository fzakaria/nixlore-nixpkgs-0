From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.gocryptfs: make test less flaky
Date: Wed, 03 Jun 2026 21:01:11 +0000
Message-ID: <527732.patch.063b1b777bbb@nixpkgs.nixlore.dev>
In-Reply-To: <527732@nixpkgs.nixlore.dev>
References: <527732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527732/commits/063b1b777bbb0edae739e07e5aa1cc9b8881f508
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes files take a bit to appear.
Wait for the file to be present to not run into this.
---
 nixos/tests/gocryptfs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/gocryptfs.nix b/nixos/tests/gocryptfs.nix
index 548f8b424e16..d0e5df5e40b5 100644
--- a/nixos/tests/gocryptfs.nix
+++ b/nixos/tests/gocryptfs.nix
@@ -44,6 +44,9 @@
     # Wait for mounts
     machine.wait_for_unit("local-fs.target")
 
+    # Sometimes gocryptfs files are slow to appear
+    machine.wait_for_file("/plain/data.txt")
+
     # Ensure the canary is alive
     machine.succeed("grep -q success /plain/data.txt")
 
