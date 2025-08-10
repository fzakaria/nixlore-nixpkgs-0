From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixosTests.tayga: add tcpdump to systemPackages
Date: Sun, 10 Aug 2025 13:43:54 +0000
Message-ID: <432528.patch.c204edcb7cd1@nixpkgs.nixlore.dev>
In-Reply-To: <432528@nixpkgs.nixlore.dev>
References: <432528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432528/commits/c204edcb7cd1b60342655e595b1d01d5f711b2bc
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it much easier to debug broken connectivity interactively,
especially if networking is broken.
---
 nixos/tests/tayga.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/tayga.nix b/nixos/tests/tayga.nix
index fa439b19f9b9..4a7d1e304f6a 100644
--- a/nixos/tests/tayga.nix
+++ b/nixos/tests/tayga.nix
@@ -63,6 +63,7 @@
         };
       };
       programs.mtr.enable = true;
+      environment.systemPackages = [ pkgs.tcpdump ];
     };
 
     # The router is configured with static IPv4 addresses towards the server
@@ -139,6 +140,7 @@
           "192.0.2.42" = "2001:db8::2";
         };
       };
+      environment.systemPackages = [ pkgs.tcpdump ];
     };
 
     router_nixos = {
@@ -204,6 +206,7 @@
           "192.0.2.42" = "2001:db8::2";
         };
       };
+      environment.systemPackages = [ pkgs.tcpdump ];
     };
 
     # The client is configured with static IPv6 addresses. It has also a static
@@ -235,6 +238,7 @@
         };
       };
       programs.mtr.enable = true;
+      environment.systemPackages = [ pkgs.tcpdump ];
     };
   };
 
