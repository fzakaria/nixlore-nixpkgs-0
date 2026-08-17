From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gamemode: restart the service when the package or the config is changed
Date: Mon, 17 Aug 2026 22:43:14 +0000
Message-ID: <553738.patch.1c0a33c98da5@nixpkgs.nixlore.dev>
In-Reply-To: <553738@nixpkgs.nixlore.dev>
References: <553738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553738/commits/1c0a33c98da5931fe65b549203ade03d47d3e5b9
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gamemode.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
index 3e568f9a68aa..12e7d34a8f04 100644
--- a/nixos/modules/programs/gamemode.nix
+++ b/nixos/modules/programs/gamemode.nix
@@ -92,6 +92,11 @@ in
           ]
         );
 
+        restartTriggers = [
+          cfg.package
+          config.environment.etc."gamemode.ini".source
+        ];
+
         serviceConfig.ExecStart = lib.mkIf cfg.enableRenice [
           "" # Tell systemd to clear the existing ExecStart list, to prevent appending to it.
           "${config.security.wrapperDir}/gamemoded"
