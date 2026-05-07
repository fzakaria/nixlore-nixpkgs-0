From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/home-assistant: only add ping to path when it is required
Date: Thu, 07 May 2026 15:05:54 +0000
Message-ID: <517718.patch.12b6635c0537@nixpkgs.nixlore.dev>
In-Reply-To: <517718@nixpkgs.nixlore.dev>
References: <517718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517718/commits/12b6635c05371b447e5a505d275cc53ebaaa1c59
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/home-assistant.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 3ec2664cf1ea..d4e66384ca05 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -981,9 +981,7 @@ in
           ];
           UMask = "0077";
         };
-      path = [
-        pkgs.unixtools.ping # needed for ping
-      ];
+      path = lib.optional (any useComponent componentsUsingPing) pkgs.unixtools.ping;
     };
 
     systemd.targets.home-assistant = rec {
