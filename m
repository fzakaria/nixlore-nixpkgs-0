From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librenms: update config cache
Date: Thu, 23 Oct 2025 11:34:59 +0000
Message-ID: <454858.patch.6dc1b1ed0fee@nixpkgs.nixlore.dev>
In-Reply-To: <454858@nixpkgs.nixlore.dev>
References: <454858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454858/commits/6dc1b1ed0feebfd255feb6c61c0163cd53cd9100
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise any change to .env is never reflected.

(cherry picked from commit 1119d225de6747ee87b3674ae4e67b1a8e8fabb0)
---
 nixos/modules/services/monitoring/librenms.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 43e5299cbdd6..4c0ed808a66d 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -668,6 +668,9 @@ in
           ${artisanWrapper}/bin/librenms-artisan optimize
           echo "${package}" > ${cfg.dataDir}/package
         fi
+
+        # to make sure to not read an outdated .env file
+        ${artisanWrapper}/bin/librenms-artisan config:cache
       '';
     };
 
