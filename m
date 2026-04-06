From: "karimKandil0" <kimo989yt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gatus: improve systemd hardening and set WorkingDirectory
Date: Mon, 06 Apr 2026 21:28:48 +0000
Message-ID: <507386.patch.b229033a4f0a@nixpkgs.nixlore.dev>
In-Reply-To: <507386@nixpkgs.nixlore.dev>
References: <507386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507386/commits/b229033a4f0a8b6cd6b774b2df4419bc7adecd53
X-GitHub-Login: karimKandil0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/gatus.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/monitoring/gatus.nix b/nixos/modules/services/monitoring/gatus.nix
index 3251fa961f5f..8bae95377af3 100644
--- a/nixos/modules/services/monitoring/gatus.nix
+++ b/nixos/modules/services/monitoring/gatus.nix
@@ -115,12 +115,16 @@ in
         Restart = "on-failure";
         ExecStart = getExe cfg.package;
         StateDirectory = "gatus";
+        WorkingDirectory = "/var/lib/gatus";
         SyslogIdentifier = "gatus";
         EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
         # see https://github.com/prometheus-community/pro-bing#linux
         AmbientCapabilities = "CAP_NET_RAW";
         CapabilityBoundingSet = "CAP_NET_RAW";
         NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
       };
 
       environment = {
