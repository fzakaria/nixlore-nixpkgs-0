From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/adguardhome: allow AF_UNIX when log.file=="syslog"
Date: Mon, 28 Sep 2026 09:37:21 +0000
Message-ID: <567810.patch.db280ba7ac0d@nixpkgs.nixlore.dev>
In-Reply-To: <567810@nixpkgs.nixlore.dev>
References: <567810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567810/commits/db280ba7ac0d0d0917da160eecdaebf38fbbd38d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ac56136e5ca34117b18f98cae244b934182a0c8)
---
 nixos/modules/services/networking/adguardhome.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
index 5d6c4459aa8e..396046ad8140 100644
--- a/nixos/modules/services/networking/adguardhome.nix
+++ b/nixos/modules/services/networking/adguardhome.nix
@@ -238,6 +238,8 @@ in
           "AF_INET"
           "AF_INET6"
         ]
+        # AF_UNIX to be able to connect to e.g. /dev/log
+        ++ lib.optionals (cfg.settings.log.file or "" == "syslog") [ "AF_UNIX" ]
         ++ lib.optionals cfg.allowDHCP [ "AF_PACKET" ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
