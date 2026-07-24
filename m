From: "Leon Hubrich" <mail@leon-hubrich.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: enable TCP_AO on >= 6.7
Date: Fri, 24 Jul 2026 17:46:21 +0000
Message-ID: <545315.patch.bffac658435e@nixpkgs.nixlore.dev>
In-Reply-To: <545315@nixpkgs.nixlore.dev>
References: <545315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545315/commits/bffac658435efe9c2b977d07cafaab308846ac5c
X-GitHub-Login: AWildLeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables TCP Authentication Option (RFC 5925) support in the kernel.
Gated to 6.7+ where the option was introduced.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index b30adcd27ea4..70b251065dc2 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -303,6 +303,7 @@ let
       XDP_SOCKETS = yes;
       XDP_SOCKETS_DIAG = yes;
       WAN = yes;
+      TCP_AO = whenAtLeast "6.7" yes;
       TCP_CONG_ADVANCED = yes;
       TCP_CONG_CUBIC = yes; # This is the default congestion control algorithm since 2.6.19
       # Required by systemd per-cgroup firewalling
