From: "Thomas Bemme" <thomas.bemme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-unwrapped: 155.0.1-1 -> 156.0-1
Date: Thu, 17 Sep 2026 17:51:44 +0000
Message-ID: <564300.patch.3c8e5726a85b@nixpkgs.nixlore.dev>
In-Reply-To: <564300@nixpkgs.nixlore.dev>
References: <564300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564300/commits/3c8e5726a85b989076c25b4481b3d2e6162f1057
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e98c2c03200c790b00388b894b985e871ec6d458)
---
 pkgs/by-name/li/librewolf-unwrapped/librewolf.nix |  7 ++++---
 pkgs/by-name/li/librewolf-unwrapped/src.json      | 10 +++++-----
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
index a58fb3f9303a..86773237b7c7 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
@@ -45,6 +45,8 @@ rec {
     cp ${source}/assets/search-config-icons.json services/settings/dumps/main/search-config-icons.json
     cp ${source}/assets/2c4b8834-030c-4097-a887-c7506689095c services/settings/dumps/main/search-config-icons
     cp ${source}/assets/2c4b8834-030c-4097-a887-c7506689095c.meta.json services/settings/dumps/main/search-config-icons
+    cp ${source}/assets/marsigner.der toolkit/mozapps/update/updater/release_primary.der
+    cp ${source}/assets/marsigner2.der toolkit/mozapps/update/updater/release_secondary.der
     sed -i '/MOZ_SERVICES_HEALTHREPORT/ s/True/False/' browser/moz.configure
 
     cp ${source}/patches/pref-pane/category-librewolf.svg browser/themes/shared/preferences
@@ -53,9 +55,8 @@ rec {
     cp ${source}/patches/pref-pane/librewolf.js browser/components/preferences
 
     # override firefox version
-    for fn in browser/config/version.txt browser/config/version_display.txt; do
-      echo "${packageVersion}" > "$fn"
-    done
+    echo "${firefox.version}" > browser/config/version.txt
+    echo "${packageVersion}" > browser/config/version_display.txt
 
     echo "patching appstrings.properties"
     find . -path '*/appstrings.properties' -exec sed -i s/Firefox/LibreWolf/ {} \;
diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.json b/pkgs/by-name/li/librewolf-unwrapped/src.json
index 5885fcd34d29..786552fc210a 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/src.json
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.json
@@ -1,11 +1,11 @@
 {
-  "packageVersion": "155.0.1-1",
+  "packageVersion": "156.0-1",
   "source": {
-    "rev": "155.0.1-1",
-    "hash": "sha256-UjGUEDRohgDcNYUnX7EhNvDRPHUcYuC3GsNOpJ3yYFw="
+    "rev": "156.0-1",
+    "hash": "sha256-r5i+lFRxx5pcMcDotl9gIEuRytqyY0/opAYTcljUF4c="
   },
   "firefox": {
-    "version": "155.0.1",
-    "hash": "sha512-bRN6ejFcsdCqwaP+MUr4D+KQxJt8Lkf4aHsl1HIJJ7Kg3HGj2p119sq0eQZ9sRTKpnMtF+iIsKv86ZI4qK8POQ=="
+    "version": "156.0",
+    "hash": "sha512-BGMwSgiYZw0kgRT2b3wjUWauI5fDmJp8h4yW8MWJ+7uh8ch0MtqiJjO5+t2UOUrfHcN/DmfSKwZsde/l7q11zg=="
   }
 }
