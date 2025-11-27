From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/slimserver: allow only ipv4
Date: Thu, 27 Nov 2025 14:14:28 +0000
Message-ID: <465619.patch.09ad882caa5c@nixpkgs.nixlore.dev>
In-Reply-To: <465619@nixpkgs.nixlore.dev>
References: <465619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465619/commits/09ad882caa5cd38bafa424ee934cc6b09471d0b4
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/slimserver.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/audio/slimserver.nix b/nixos/modules/services/audio/slimserver.nix
index 0f124505addf..c699881811c0 100644
--- a/nixos/modules/services/audio/slimserver.nix
+++ b/nixos/modules/services/audio/slimserver.nix
@@ -52,6 +52,11 @@ in
         User = "slimserver";
         # Issue 40589: Disable broken image/video support (audio still works!)
         ExecStart = "${lib.getExe cfg.package} --logdir ${cfg.dataDir}/logs --prefsdir ${cfg.dataDir}/prefs --cachedir ${cfg.dataDir}/cache --noimage --novideo";
+        # Allow only IPv4 since slimserver breaks with IPv6
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_UNIX"
+        ];
       };
     };
 
