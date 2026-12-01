From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.networking: test route options with networkd checks
Date: Tue, 01 Dec 2026 10:40:11 +0000
Message-ID: <596051.patch.7338946d5a7d@nixpkgs.nixlore.dev>
In-Reply-To: <596051@nixpkgs.nixlore.dev>
References: <596051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596051/commits/7338946d5a7d527f3e8f85bf794271f9fabcf5ea
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/networking/networkd-and-scripted.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index ac0970728701..9732c4ad709f 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -1358,6 +1358,18 @@ let
                 scope = "link";
               };
             }
+            {
+              address = "10.1.0.0";
+              prefixLength = 16;
+              options = {
+                metric = "100";
+                initcwnd = "10";
+                initrwnd = "20";
+                quickack = "1";
+                fastopen_no_cookie = "1";
+                scope = "link";
+              };
+            }
             {
               address = "192.168.2.0";
               prefixLength = 24;
@@ -1371,6 +1383,7 @@ let
       testScript = ''
         targetIPv4Table = [
             "10.0.0.0/16 proto static scope link mtu 1500",
+            "10.1.0.0/16 proto static scope link metric 100 initcwnd 10 initrwnd 20 quickack 1 fastopen_no_cookie 1",
             "192.168.1.0/24 proto kernel scope link src 192.168.1.2",
             "192.168.2.0/24 via 192.168.1.1 proto static",
         ]
@@ -1385,7 +1398,7 @@ let
         machine.wait_for_unit("network.target")
 
         with subtest("test routing tables"):
-            ipv4Table = machine.succeed("ip -4 route list dev eth0 | head -n3").strip()
+            ipv4Table = machine.succeed("ip -4 route list dev eth0 | head -n4").strip()
             ipv6Table = machine.succeed("ip -6 route list dev eth0 | head -n3").strip()
             assert [
                 l.strip() for l in ipv4Table.splitlines()
