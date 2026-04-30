From: "tsukumo" <contact@tsukumo.f5.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cloudflare-warp: fix routing with strict rp_filter
Date: Thu, 30 Apr 2026 08:23:14 +0000
Message-ID: <515001.patch.74fc4b0d899b@nixpkgs.nixlore.dev>
In-Reply-To: <515001@nixpkgs.nixlore.dev>
References: <515001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515001/commits/74fc4b0d899bd091204ae9f3a858fb603efe097b
X-GitHub-Login: Thukumo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cloudflare WARP uses fwmark for policy-based routing, which causes packets
to be dropped by the kernel when strict reverse path filtering (rp_filter = 1)
is enabled (the default in NixOS).

This commit sets `net.ipv4.conf.all.src_valid_mark = 1` when the module is
enabled. This instructs the kernel to consider fwmark during rp_filter validation,
resolving the routing issue without needing to globally weaken the firewall
to `checkReversePath = "loose"`.

Fixes #504119

Signed-off-by: tsukumo <contact@tsukumo.f5.si>
---
 nixos/modules/services/networking/cloudflare-warp.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/cloudflare-warp.nix b/nixos/modules/services/networking/cloudflare-warp.nix
index 9cd946903adc..b49b5aac7bcb 100644
--- a/nixos/modules/services/networking/cloudflare-warp.nix
+++ b/nixos/modules/services/networking/cloudflare-warp.nix
@@ -43,6 +43,10 @@ in
       allowedUDPPorts = [ cfg.udpPort ];
     };
 
+    boot.kernel.sysctl = {
+      "net.ipv4.conf.all.src_valid_mark" = 1;
+    };
+
     systemd.tmpfiles.rules = [
       "d ${cfg.rootDir}    - root root"
       "z ${cfg.rootDir}    - root root"
