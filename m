From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireguard: assert peer names are valid systemd credential names under networkd
Date: Sat, 22 Aug 2026 12:45:55 +0000
Message-ID: <555385.patch.d228abf71822@nixpkgs.nixlore.dev>
In-Reply-To: <555385@nixpkgs.nixlore.dev>
References: <555385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555385/commits/d228abf7182248a5d2d8594b1d7ad775f298b358
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

networking.wireguard.interfaces.<name>.peers[].name is embedded into a
systemd credential ID (LoadCredential=) when the peer has a
presharedKeyFile and networkd is used. systemd's credential_name_valid()
requires the name to be printable ASCII with no "/", ":", "." or " ". A
peer name violating this currently produces a broken credential
silently. Fail eval instead, with a message describing the actual
constraint.
---
 nixos/modules/services/networking/wireguard-networkd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
index 7afcba232989..1d49c77b606b 100644
--- a/nixos/modules/services/networking/wireguard-networkd.nix
+++ b/nixos/modules/services/networking/wireguard-networkd.nix
@@ -227,6 +227,10 @@ in
             assertion = peer.dynamicEndpointRefreshRestartSeconds == null;
             message = "networking.wireguard.interfaces.${name}.peers[].dynamicEndpointRefreshRestartSeconds cannot be used with networkd.";
           }
+          {
+            assertion = builtins.match "[ -.0-9;-~]*" peer.name != null;
+            message = "networking.wireguard.interfaces.${name}.peers[].name value \"${peer.name}\" is not a valid systemd credential name when using networkd.";
+          }
         ])
       )
     );
