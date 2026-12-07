From: "Sorin Iclanzan" <sorin@iclanzan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: add AF_NETLINK to RestrictAddressFamilies
Date: Mon, 07 Dec 2026 09:42:46 +0000
Message-ID: <598684.patch.5869d30fc25e@nixpkgs.nixlore.dev>
In-Reply-To: <598684@nixpkgs.nixlore.dev>
References: <598684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598684/commits/5869d30fc25ebf5ce24c112f70a9a9f8f605394f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to add `AF_NETLINK` to `RestrictAddressFamilies` in order for Frigate to be able to access my Coral over USB.

(cherry picked from commit 01fc70c65b9fe755224e938c1e88a069467e2009)
---
 nixos/modules/services/video/frigate.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 64410ee9d4b7..7e613794e6f3 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -853,7 +853,8 @@ in
           "AF_INET"
           "AF_INET6"
           "AF_UNIX"
-        ];
+        ]
+        ++ optionals withCoralUSB [ "AF_NETLINK" ];
 
         # Deny namespace creation
         RestrictNamespaces = true;
