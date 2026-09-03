From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rainloop-{community,standard}: drop
Date: Thu, 03 Sep 2026 08:54:48 +0000
Message-ID: <559440.patch.433a9a9c3038@nixpkgs.nixlore.dev>
In-Reply-To: <559440@nixpkgs.nixlore.dev>
References: <559440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559440/commits/433a9a9c303867c665a13c1aa7aa736d550f0f06
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived it: https://github.com/RainLoop/rainloop-webmail

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/servers/rainloop/default.nix             | 91 -------------------
 .../servers/rainloop/fix-cve-2022-29360.patch | 23 -----
 pkgs/top-level/aliases.nix                    |  2 +
 pkgs/top-level/all-packages.nix               |  5 -
 4 files changed, 2 insertions(+), 119 deletions(-)
 delete mode 100644 pkgs/servers/rainloop/default.nix
 delete mode 100644 pkgs/servers/rainloop/fix-cve-2022-29360.patch

diff --git a/pkgs/servers/rainloop/default.nix b/pkgs/servers/rainloop/default.nix
deleted file mode 100644
index 6fc796bbc0f6..000000000000
--- a/pkgs/servers/rainloop/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cacert,
-  unzip,
-  writeText,
-  dos2unix,
-  dataPath ? "/var/lib/rainloop",
-}:
-let
-  common =
-    { edition, sha256 }:
-    stdenv.mkDerivation rec {
-      pname = "rainloop${lib.optionalString (edition != "") "-${edition}"}";
-      version = "1.16.0";
-
-      nativeBuildInputs = [
-        unzip
-        dos2unix
-      ];
-
-      unpackPhase = ''
-        mkdir rainloop
-        unzip -q -d rainloop $src
-      '';
-
-      src = fetchurl {
-        url = "https://github.com/RainLoop/rainloop-webmail/releases/download/v${version}/rainloop-${edition}${
-          lib.optionalString (edition != "") "-"
-        }${version}.zip";
-        sha256 = sha256;
-      };
-
-      prePatch = ''
-        dos2unix ./rainloop/rainloop/v/1.16.0/app/libraries/MailSo/Base/HtmlUtils.php
-      '';
-
-      patches = [
-        ./fix-cve-2022-29360.patch
-      ];
-
-      postPatch = ''
-        unix2dos ./rainloop/rainloop/v/1.16.0/app/libraries/MailSo/Base/HtmlUtils.php
-      '';
-
-      includeScript = writeText "include.php" ''
-        <?php
-
-        /**
-         * @return string
-         */
-        function __get_custom_data_full_path()
-        {
-          $v = getenv('RAINLOOP_DATA_DIR', TRUE);
-          return $v === FALSE ? '${dataPath}' : $v;
-        }
-      '';
-
-      installPhase = ''
-        mkdir $out
-        cp -r rainloop/* $out
-        rm $out/rainloop/v/${version}/app/libraries/tmhOAuth/cacert.pem
-        ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt \
-          $out/rainloop/v/${version}/app/libraries/tmhOAuth/cacert.pem
-        rm -rf $out/data
-        cp ${includeScript} $out/include.php
-        mkdir $out/data
-        chmod 700 $out/data
-      '';
-
-      meta = {
-        description = "Simple, modern & fast web-based email client";
-        homepage = "https://www.rainloop.net";
-        downloadPage = "https://github.com/RainLoop/rainloop-webmail/releases";
-        license = with lib.licenses; if edition == "" then unfree else agpl3Only;
-        platforms = lib.platforms.all;
-        maintainers = [ ];
-      };
-    };
-in
-{
-  rainloop-community = common {
-    edition = "community";
-    sha256 = "sha256-25ScQ2OwSKAuqg8GomqDhpebhzQZjCk57h6MxUNiymc=";
-  };
-  rainloop-standard = common {
-    edition = "";
-    sha256 = "sha256-aYCwqFqhJEeakn4R0MUDGcSp+M47JbbCrbYaML8aeSs=";
-  };
-}
diff --git a/pkgs/servers/rainloop/fix-cve-2022-29360.patch b/pkgs/servers/rainloop/fix-cve-2022-29360.patch
deleted file mode 100644
index 5ee7ad1103d6..000000000000
--- a/pkgs/servers/rainloop/fix-cve-2022-29360.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-Fetched from https://blog.sonarsource.com/rainloop-emails-at-risk-due-to-code-flaw/
-
---- a/rainloop/rainloop/v/1.16.0/app/libraries/MailSo/Base/HtmlUtils.php
-+++ b/rainloop/rainloop/v/1.16.0/app/libraries/MailSo/Base/HtmlUtils.php
-@@ -239,7 +239,8 @@ class HtmlUtils
- 				$oWrapHtml->setAttribute($sKey, $sValue);
- 			}
- 
--			$oWrapDom = $oDom->createElement('div', '___xxx___');
-+			$rand_str = base64_encode(random_bytes(32));
-+			$oWrapDom = $oDom->createElement('div', $rand_str);
- 			$oWrapDom->setAttribute('data-x-div-type', 'body');
- 			foreach ($aBodylAttrs as $sKey => $sValue)
- 			{
-@@ -250,7 +251,7 @@ class HtmlUtils
- 
- 			$sWrp = $oDom->saveHTML($oWrapHtml);
- 
--			$sResult = \str_replace('___xxx___', $sResult, $sWrp);
-+			$sResult = \str_replace($rand_str, $sResult, $sWrp);
- 		}
- 
- 		$sResult = \str_replace(\MailSo\Base\HtmlUtils::$KOS, ':', $sResult);
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7a7ea3ccf2ae..f70d8ad8cde7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2355,6 +2355,8 @@ mapAliases {
   ragnarwm = throw "'ragnarwm' has been removed as it was broken"; # Added 2026-04-21
   railway-travel = throw "'railway-travel' has been renamed to/replaced by 'diebahn'"; # Converted to throw 2025-10-27
   rainbowstream = throw "'rainbowstream' has been removed because the Twitter streaming API it depends on was retired"; # Added 2026-09-06
+  rainloop-community = throw "'rainloop-community' has been removed because RainLoop is archived upstream; consider the maintained SnappyMail successor."; # Added 2026-09-02
+  rainloop-standard = throw "'rainloop-standard' has been removed because RainLoop is archived upstream; consider the maintained SnappyMail successor."; # Added 2026-09-02
   rambox-pro = throw "'rambox-pro' has been renamed to/replaced by 'rambox'"; # Converted to throw 2025-10-27
   rapidjson-unstable = throw "'rapidjson-unstable' has been renamed to/replaced by 'rapidjson'"; # Converted to throw 2025-10-27
   rapidsvn = throw "'rapidsvn' has been removed because upstream archived the project after development stopped in August 2021"; # Added 2026-09-02
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51d1f3b1a190..f692fac723ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1627,11 +1627,6 @@ with pkgs;
 
   steampipePackages = recurseIntoAttrs (callPackage ../tools/misc/steampipe-packages { });
 
-  inherit (callPackages ../servers/rainloop { })
-    rainloop-community
-    rainloop-standard
-    ;
-
   roundcubePlugins = recurseIntoAttrs (callPackage ../by-name/ro/roundcube/plugins { });
 
   xmlsort = perlPackages.XMLFilterSort;
