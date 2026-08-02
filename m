From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixosTests.networkmanager.eap{,files}: fix log match
Date: Sun, 02 Aug 2026 00:44:46 +0000
Message-ID: <548280.patch.e0cdac98fae7@nixpkgs.nixlore.dev>
In-Reply-To: <548280@nixpkgs.nixlore.dev>
References: <548280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548280/commits/e0cdac98fae7ab02bb35fc8651ce4ef6c29dee3a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/networking/networkmanager.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
index 55f65897e3cc..27703a4d8afb 100644
--- a/nixos/tests/networking/networkmanager.nix
+++ b/nixos/tests/networking/networkmanager.nix
@@ -245,8 +245,8 @@ let
           client.wait_for_unit("NetworkManager.service")
           router.wait_for_unit("freeradius.service")
           router.wait_for_unit("hostapd.service")
-          router.wait_until_succeeds("journalctl -b --unit freeradius.service | grep \"Sent Access-Accept\"")
-          router.wait_until_succeeds("journalctl -b --unit freeradius.service | grep \"TLS-Client-Cert-Common-Name := \\\"client1.example.com\\\"\"")
+          router.wait_until_succeeds("journalctl -b --unit freeradius.service --grep='Sent Access-Accept'")
+          router.wait_until_succeeds("journalctl -b --unit freeradius.service --grep='TLS-Client-Cert-Common-Name = \"client1.example.com\"'")
         '';
       };
     eapFiles = {
@@ -294,8 +294,8 @@ let
         client.wait_for_unit("NetworkManager.service")
         router.wait_for_unit("freeradius.service")
         router.wait_for_unit("hostapd.service")
-        router.wait_until_succeeds("journalctl -b --unit freeradius.service | grep \"Sent Access-Accept\"")
-        router.wait_until_succeeds("journalctl -b --unit freeradius.service | grep \"TLS-Client-Cert-Common-Name := \\\"client1.example.com\\\"\"")
+        router.wait_until_succeeds("journalctl -b --unit freeradius.service --grep='Sent Access-Accept'")
+        router.wait_until_succeeds("journalctl -b --unit freeradius.service --grep='TLS-Client-Cert-Common-Name = \"client1.example.com\"'")
       '';
     };
   };
