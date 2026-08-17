From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/tests: nix.enable = false in containers
Date: Mon, 17 Aug 2026 21:51:45 +0000
Message-ID: <553728.patch.2cdb5b3f03e3@nixpkgs.nixlore.dev>
In-Reply-To: <553728@nixpkgs.nixlore.dev>
References: <553728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553728/commits/2cdb5b3f03e35f97238205af97d8ec4cf932f843
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests do not use nix, and nix was disabled on the test hosts
by default.
Running a nix-requiring container on a host without nix does not
work, so we have to disable it where it is not needed.
---
 nixos/tests/rstp.nix            | 1 +
 nixos/tests/systemd-journal.nix | 4 +++-
 nixos/tests/yggdrasil.nix       | 1 +
 3 files changed, 5 insertions(+), 1 deletion(-)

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
 
diff --git a/nixos/tests/yggdrasil.nix b/nixos/tests/yggdrasil.nix
index 5b0762c7f08f..9086d1108fe2 100644
--- a/nixos/tests/yggdrasil.nix
+++ b/nixos/tests/yggdrasil.nix
@@ -138,6 +138,7 @@ in
             services.httpd.enable = true;
             services.httpd.adminAddr = "foo@example.org";
             networking.firewall.allowedTCPPorts = [ 80 ];
+            nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
         };
       };
