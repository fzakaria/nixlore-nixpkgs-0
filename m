From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pppd: fix ~/.ppprc warning and nolog overriding peer log options
Date: Thu, 12 Nov 2026 15:31:13 +0000
Message-ID: <587239.patch.1ef9a45f8f71@nixpkgs.nixlore.dev>
In-Reply-To: <587239@nixpkgs.nixlore.dev>
References: <587239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587239/commits/1ef9a45f8f71175e95b0084570cc374a54a999eb
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pppd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
index ed41512e14df..87916a223c19 100644
--- a/nixos/modules/services/networking/pppd.nix
+++ b/nixos/modules/services/networking/pppd.nix
@@ -97,7 +97,7 @@ in
             in
             {
               Type = "notify";
-              ExecStart = "${getBin cfg.package}/sbin/pppd call ${peerCfg.name} up_sdnotify nolog";
+              ExecStart = "${getBin cfg.package}/sbin/pppd nolog call ${peerCfg.name} up_sdnotify";
               Restart = "always";
               RestartSec = 5;
 
@@ -110,7 +110,7 @@ in
               PrivateMounts = true;
               PrivateTmp = true;
               ProtectControlGroups = true;
-              ProtectHome = true;
+              ProtectHome = "tmpfs";
               ProtectHostname = true;
               ProtectKernelModules = true;
               # pppd can be configured to tweak kernel settings.
