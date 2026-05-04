From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] fixup! nixos/tests: container nix.enable = false
Date: Mon, 04 May 2026 21:31:44 +0000
Message-ID: <516645.patch.d15519774edb@nixpkgs.nixlore.dev>
In-Reply-To: <516645@nixpkgs.nixlore.dev>
References: <516645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516645/commits/d15519774edbbe0edca006d468ad677f6731b5c8
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rstp.nix            | 1 +
 nixos/tests/systemd-journal.nix | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/rstp.nix b/nixos/tests/rstp.nix
index 23477f5a63d8..ebb5290cbb89 100644
--- a/nixos/tests/rstp.nix
+++ b/nixos/tests/rstp.nix
@@ -23,6 +23,7 @@
                 };
               };
             };
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
         };
       };
diff --git a/nixos/tests/systemd-journal.nix b/nixos/tests/systemd-journal.nix
index e2867de95f64..a7de58f5a5a1 100644
--- a/nixos/tests/systemd-journal.nix
+++ b/nixos/tests/systemd-journal.nix
@@ -20,7 +20,9 @@
   nodes.containerCheck = {
     containers.c1 = {
       autoStart = true;
-      config = { };
+      config = {
+        nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
+      };
     };
   };
 
