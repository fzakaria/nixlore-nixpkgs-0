From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 155.0.1-1 -> 156.0-1
Date: Wed, 16 Sep 2026 13:38:53 +0000
Message-ID: <563896.r5223450937@nixpkgs.nixlore.dev>
In-Reply-To: <563896@nixpkgs.nixlore.dev>
References: <563896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563896#pullrequestreview-5223450937
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upstream [changed a few things](https://librewolf.dev/librewolf/source/commits/branch/main/scripts/librewolf-patches.py) here and there in `librewolf-patches.py`. We have to reflect this in  `librewolf.nix`.

Something like this should do the trick:

```patch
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
```
