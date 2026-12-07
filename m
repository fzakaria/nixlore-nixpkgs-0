From: "Sorin Iclanzan" <sorin@iclanzan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: add AF_NETLINK to RestrictAddressFamilies
Date: Mon, 07 Dec 2026 00:38:08 +0000
Message-ID: <598523.patch.01fc70c65b9f@nixpkgs.nixlore.dev>
In-Reply-To: <598523@nixpkgs.nixlore.dev>
References: <598523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598523/commits/01fc70c65b9fe755224e938c1e88a069467e2009
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to add `AF_NETLINK` to `RestrictAddressFamilies` in order for Frigate to be able to access my Coral over USB.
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
