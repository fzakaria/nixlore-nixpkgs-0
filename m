From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nordvpn: fix DNS leak outside the tunnel
Date: Mon, 02 Nov 2026 14:28:42 +0000
Message-ID: <582251.patch.1987d5587c5b@nixpkgs.nixlore.dev>
In-Reply-To: <582251@nixpkgs.nixlore.dev>
References: <582251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582251/commits/1987d5587c5b6c486aabf9df02de9c9f6c2ef835
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow SetLinkDomains, SetLinkDefaultRoute, SetLinkDNSSEC and
RevertLink in the polkit rule so that DNS queries go through the
nordlynx tunnel.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/networking/nordvpn.nix | 9 ++++++++-
 nixos/tests/nordvpn.nix                       | 2 ++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index b9a89ac23fe5..94f480ffdc53 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -87,7 +87,14 @@ in
       enable = true;
       extraConfig = ''
         polkit.addRule(function(action, subject) {
-          if (action.id == "org.freedesktop.resolve1.set-dns-servers"
+          var actions = [
+            "org.freedesktop.resolve1.revert",
+            "org.freedesktop.resolve1.set-default-route",
+            "org.freedesktop.resolve1.set-dns-servers",
+            "org.freedesktop.resolve1.set-dnssec",
+            "org.freedesktop.resolve1.set-domains",
+          ];
+          if (actions.indexOf(action.id) >= 0
               && subject.isInGroup("${cfg.group}")) {
             return polkit.Result.YES;
           }
diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
index 198ae2901218..764fe345c8fd 100644
--- a/nixos/tests/nordvpn.nix
+++ b/nixos/tests/nordvpn.nix
@@ -134,6 +134,8 @@
 
       def verify_polkit_rules(self):
         rules = self.machine.succeed("cat /etc/polkit-1/rules.d/10-nixos.rules")
+        for action in [ "revert", "set-default-route", "set-dns-servers", "set-dnssec", "set-domains" ]:
+          assert f'"org.freedesktop.resolve1.{action}"' in rules, f"expected polkit rules to allow resolve1 {action}"
         expected = f'subject.isInGroup("{self.nordvpn_group}")'
         assert expected in rules, f"expected polkit rules to reference group {self.nordvpn_group}"
 
