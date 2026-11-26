From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: enable XFRM_STATISTICS
Date: Thu, 26 Nov 2026 21:18:47 +0000
Message-ID: <593852.patch.a25a3b14af72@nixpkgs.nixlore.dev>
In-Reply-To: <593852@nixpkgs.nixlore.dev>
References: <593852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593852/commits/a25a3b14af72dd30a2d54fc0deaf3712c9179a14
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 3ef913b68ebb..a1cdd14eb73f 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -386,6 +386,9 @@ let
       INET_ESPINTCP = yes;
       INET6_ESPINTCP = yes;
 
+      # IPsec error counters in /proc/net/xfrm_stat
+      XFRM_STATISTICS = yes;
+
       # enable multipath-tcp
       MPTCP = yes;
       MPTCP_IPV6 = yes;
