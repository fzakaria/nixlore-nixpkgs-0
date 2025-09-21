From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: use `services.resolved.settings`
Date: Sun, 21 Sep 2025 23:38:57 +0000
Message-ID: <445089.patch.c56a023eb529@nixpkgs.nixlore.dev>
In-Reply-To: <445089@nixpkgs.nixlore.dev>
References: <445089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445089/commits/c56a023eb5292887c24ba43528dc1f033d4fbf21
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/clatd.nix                         | 4 +---
 nixos/tests/systemd-resolved.nix              | 2 +-
 nixos/tests/systemd-timesyncd-nscd-dnssec.nix | 2 +-
 3 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/clatd.nix b/nixos/tests/clatd.nix
index d5241eb646ab..0c8e79665c89 100644
--- a/nixos/tests/clatd.nix
+++ b/nixos/tests/clatd.nix
@@ -128,9 +128,7 @@
         };
       };
 
-      services.resolved.extraConfig = ''
-        DNSStubListener=no
-      '';
+      services.resolved.settings.Resolve.DNSStubListener = "no";
 
       networking.extraHosts = ''
         192.0.0.171 ipv4only.arpa
diff --git a/nixos/tests/systemd-resolved.nix b/nixos/tests/systemd-resolved.nix
index 25b926c75fdc..5d526d46a4db 100644
--- a/nixos/tests/systemd-resolved.nix
+++ b/nixos/tests/systemd-resolved.nix
@@ -50,7 +50,7 @@
         }
       ];
       services.resolved.enable = true;
-      services.resolved.fallbackDns = [ ];
+      services.resolved.settings.Resolve.FallbackDNS = [ ];
       networking.useNetworkd = true;
       networking.useDHCP = false;
       systemd.network.networks."40-eth0".enable = false;
diff --git a/nixos/tests/systemd-timesyncd-nscd-dnssec.nix b/nixos/tests/systemd-timesyncd-nscd-dnssec.nix
index d68b324858c0..6be48dd83dba 100644
--- a/nixos/tests/systemd-timesyncd-nscd-dnssec.nix
+++ b/nixos/tests/systemd-timesyncd-nscd-dnssec.nix
@@ -44,7 +44,7 @@ in
 
       # Enable systemd-resolved with DNSSEC and use the local DNS as a name server
       services.resolved.enable = true;
-      services.resolved.dnssec = "true";
+      services.resolved.settings.Resolve.DNSSEC = "true";
       networking.nameservers = [ eth1IP ];
 
       # Configure systemd-timesyncd to use our NTP hostname
