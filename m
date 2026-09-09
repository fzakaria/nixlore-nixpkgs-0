From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/weblate: use structuredAttrs instead of passAsFile
Date: Wed, 09 Sep 2026 17:06:52 +0000
Message-ID: <561663.patch.1379fa23912a@nixpkgs.nixlore.dev>
In-Reply-To: <561663@nixpkgs.nixlore.dev>
References: <561663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561663/commits/1379fa23912adfba27d19f48dd5b43cb506de802
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/weblate.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index 48d834e97a3e..6836390ece81 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -126,14 +126,14 @@ let
     pkgs.runCommand "weblate_settings.py"
       {
         inherit weblateConfig;
-        passAsFile = [ "weblateConfig" ];
+        __structuredAttrs = true;
       }
       ''
         mkdir -p $out
-        cat \
-          ${python.pkgs.weblate}/${python.sitePackages}/weblate/settings_example.py \
-          $weblateConfigPath \
-          > $out/settings.py
+        (
+          cat ${python.pkgs.weblate}/${python.sitePackages}/weblate/settings_example.py
+          printf "%s" "$weblateConfig"
+        ) > $out/settings.py
       '';
 
   environment = {
