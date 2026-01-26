From: "iopq" <iop_jr@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2raya: fix modprobe call failing
Date: Mon, 26 Jan 2026 15:29:42 +0000
Message-ID: <484051.patch.c66de29c5f14@nixpkgs.nixlore.dev>
In-Reply-To: <484051@nixpkgs.nixlore.dev>
References: <484051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484051/commits/c66de29c5f14eb7dd0c7739ee7ac817ba6c22690
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/v2raya.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
index acc0a38b049f..52c7a09e1fd8 100644
--- a/nixos/modules/services/networking/v2raya.nix
+++ b/nixos/modules/services/networking/v2raya.nix
@@ -65,6 +65,7 @@ in
             iptables
             bash
             iproute2
+            kmod
           ]
           ++ lib.optionals nftablesEnabled [ nftables ]; # required by v2rayA TProxy functionality
       };
