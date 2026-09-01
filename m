From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: enable TCP_AO if not 32 bit
Date: Tue, 01 Sep 2026 20:29:41 +0000
Message-ID: <558908.patch.63dae2064204@nixpkgs.nixlore.dev>
In-Reply-To: <558908@nixpkgs.nixlore.dev>
References: <558908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558908/commits/63dae2064204b9f3d51620db0f9d6a0953b87085
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feature does not work on 32 bit systems
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 0f4102740f91..86bc58a6d141 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -303,7 +303,7 @@ let
       XDP_SOCKETS = yes;
       XDP_SOCKETS_DIAG = yes;
       WAN = yes;
-      TCP_AO = whenAtLeast "6.7" yes;
+      TCP_AO = (lib.mkIf (!stdenv.hostPlatform.is32bit) (whenAtLeast "6.7" yes));
       TCP_CONG_ADVANCED = yes;
       TCP_CONG_CUBIC = yes; # This is the default congestion control algorithm since 2.6.19
       # Required by systemd per-cgroup firewalling
