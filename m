From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: tests: Ensure end-user DHCPv6-PD log message is recorded
Date: Sat, 20 Sep 2025 09:38:36 +0000
Message-ID: <444576.patch.71a85687dfcc@nixpkgs.nixlore.dev>
In-Reply-To: <444576@nixpkgs.nixlore.dev>
References: <444576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444576/commits/71a85687dfcc7336f74f27871a5efa646af61e4d
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
index 5ab21bee0195..72acb6dee63a 100644
--- a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
+++ b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
@@ -338,6 +338,9 @@ import ./make-test-python.nix (
 
       # wait until the uplink interface has a good status
       router.systemctl("start network-online.target")
+      router.wait_until_succeeds(
+        "journalctl -o cat -u systemd-networkd.service --grep 'eth1: DHCP: received delegated prefix 2001:db8:1000::/48'"
+      )
       router.wait_for_unit("network-online.target")
       router.wait_until_succeeds("ping -6 -c1 2001:DB8::1")
 
