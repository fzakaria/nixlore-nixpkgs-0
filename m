From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/weblate: Fix module
Date: Tue, 22 Sep 2026 17:35:23 +0000
Message-ID: <565943.patch.9b8340bc569e@nixpkgs.nixlore.dev>
In-Reply-To: <565943@nixpkgs.nixlore.dev>
References: <565943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565943/commits/9b8340bc569ec4bdb226dc16456d3fd9f1a61b92
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/weblate.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index 59dcd1565a16..48d834e97a3e 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -26,8 +26,12 @@ let
           # Use a settings module in dataDir, to avoid having to rebuild the package
           # when user changes settings.
           makeWrapperArgs = (old.makeWrapperArgs or [ ]) ++ [
-            "--set PYTHONPATH  \"${settingsDir}\""
-            "--set DJANGO_SETTINGS_MODULE \"settings\""
+            "--set"
+            "PYTHONPATH"
+            settingsDir
+            "--set"
+            "DJANGO_SETTINGS_MODULE"
+            "settings"
           ];
         })
       );
