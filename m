From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/home-assistant: add pico2wave to path when it is required
Date: Thu, 07 May 2026 15:05:55 +0000
Message-ID: <517718.patch.ed40b542b143@nixpkgs.nixlore.dev>
In-Reply-To: <517718@nixpkgs.nixlore.dev>
References: <517718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517718/commits/ed40b542b143672a84d050b0911799e9d6c8b36b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/home-assistant.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index d4e66384ca05..e5ff8b733ee6 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -981,7 +981,9 @@ in
           ];
           UMask = "0077";
         };
-      path = lib.optional (any useComponent componentsUsingPing) pkgs.unixtools.ping;
+      path =
+        lib.optional (useComponent "picotts") pkgs.picotts
+        ++ lib.optional (any useComponent componentsUsingPing) pkgs.unixtools.ping;
     };
 
     systemd.targets.home-assistant = rec {
