From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixosTests.tayga: set hostName
Date: Sun, 10 Aug 2025 13:43:51 +0000
Message-ID: <432528.patch.b33575d05d8c@nixpkgs.nixlore.dev>
In-Reply-To: <432528@nixpkgs.nixlore.dev>
References: <432528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432528/commits/b33575d05d8c00c4d9763c68e3d42aefa36d7fa0
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

router_systemd and router_nixos are not valid hostnames and get ignored,
showing a warning. Set them to something different instead.
---
 nixos/tests/tayga.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/tayga.nix b/nixos/tests/tayga.nix
index 32512224bb58..fa439b19f9b9 100644
--- a/nixos/tests/tayga.nix
+++ b/nixos/tests/tayga.nix
@@ -87,6 +87,7 @@
       ];
 
       networking = {
+        hostName = "router-systemd";
         useDHCP = false;
         useNetworkd = true;
         firewall.enable = false;
@@ -152,6 +153,7 @@
       ];
 
       networking = {
+        hostName = "router-nixos";
         useDHCP = false;
         firewall.enable = false;
         interfaces.eth1 = lib.mkForce {
