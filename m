From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/matrix-synapse: remove verify_keys for matrix.org
Date: Fri, 20 Nov 2026 23:25:37 +0000
Message-ID: <591067.patch.e2fd33aab774@nixpkgs.nixlore.dev>
In-Reply-To: <591067@nixpkgs.nixlore.dev>
References: <591067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591067/commits/e2fd33aab77472903ee79afb3a3f64ed96400e3a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The key we configured by default was outdated and the synapse default
these days is to just reference a homeserver and trust it, if the TLS
connection is healthy.
---
 nixos/modules/services/matrix/synapse.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index cb0263a18c50..1dc024ca1be2 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -1170,9 +1170,6 @@ in
                   default = [
                     {
                       server_name = "matrix.org";
-                      verify_keys = {
-                        "ed25519:auto" = "Noi6WqcDj0QmPxCNQqgezwTlBKrfqehY1u2FyWP9uYw";
-                      };
                     }
                   ];
                   description = ''
