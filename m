From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rainloop{,-community}: migrate to by-name
Date: Tue, 26 May 2026 15:16:54 +0000
Message-ID: <524481.patch.81610df001ab@nixpkgs.nixlore.dev>
In-Reply-To: <524481@nixpkgs.nixlore.dev>
References: <524481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524481/commits/81610df001abc58a433c93a90f3758205f76b535
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-cve-2022-29360.patch                  | 23 +++++
 .../by-name/ra/rainloop-community/package.nix | 71 +++++++++++++++
 .../fix-cve-2022-29360.patch                  | 23 +++++
 pkgs/by-name/ra/rainloop-standard/package.nix | 71 +++++++++++++++
 pkgs/servers/rainloop/default.nix             | 87 -------------------
 .../servers/rainloop/fix-cve-2022-29360.patch | 23 -----
 pkgs/top-level/all-packages.nix               |  5 --
 7 files changed, 188 insertions(+), 115 deletions(-)
 create mode 100644 pkgs/by-name/ra/rainloop-community/fix-cve-2022-29360.patch
 create mode 100644 pkgs/by-name/ra/rainloop-community/package.nix
 create mode 100644 pkgs/by-name/ra/rainloop-standard/fix-cve-2022-29360.patch
 create mode 100644 pkgs/by-name/ra/rainloop-standard/package.nix
 delete mode 100644 pkgs/servers/rainloop/default.nix
 delete mode 100644 pkgs/servers/rainloop/fix-cve-2022-29360.patch

diff --git a/pkgs/by-name/ra/rainloop-community/fix-cve-2022-29360.patch b/pkgs/by-name/ra/rainloop-community/fix-cve-2022-29360.patch
new file mode 100644
index 000000000000..5ee7ad1103d6
--- /dev/null
+++ b/pkgs/by-name/ra/rainloop-community/fix-cve-2022-29360.patch
@@ -0,0 +1,23 @@
+Fetched from https://blog.sonarsource.com/rainloop-emails-at-risk-due-to-code-flaw/
+
+--- a/rainloop/rainloop/v/1.16.0/app/libraries/MailSo/Base/HtmlUtils.php
++++ b/rainloop/rainloop/v/1.16.0/app/libraries/MailSo/Base/HtmlUtils.php
+@@ -239,7 +239,8 @@ class HtmlUtils
+ 				$oWrapHtml->setAttribute($sKey, $sValue);
+ 			}
+ 
+-			$oWrapDom = $oDom->createElement('div', '___xxx___');
++			$rand_str = base64_encode(random_bytes(32));
++			$oWrapDom = $oDom->createElement('div', $rand_str);
+ 			$oWrapDom->setAttribute('data-x-div-type', 'body');
+ 			foreach ($aBodylAttrs as $sKey => $sValue)
+ 			{
+@@ -250,7 +251,7 @@ class HtmlUtils
+ 
+ 			$sWrp = $oDom->saveHTML($oWrapHtml);
+ 
+-			$sResult = \str_replace('___xxx___', $sResult, $sWrp);
++			$sResult = \str_replace($rand_str, $sResult, $sWrp);
+ 		}
+ 
+ 		$sResult = \str_replace(\MailSo\Base\HtmlUtils::$KOS, ':', $sResult);
diff --git a/pkgs/by-name/ra/rainloop-community/package.nix b/pkgs/by-name/ra/rainloop-community/package.nix
new file mode 100644
index 000000000000..ff28ceafcfb0
--- /dev/null
+++ b/pkgs/by-name/ra/rainloop-community/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  writeText,
+  dos2unix,
+  dataPath ? "/var/lib/rainloop",
+}:
+stdenv.mkDerivation rec {
+  pname = "rainloop-community";
+  version = "1.16.0";
+
+  nativeBuildInputs = [
+    unzip
+    dos2unix
+  ];
+
+  unpackPhase = ''
+    mkdir rainloop
+    unzip -q -d rainloop $src
+  '';
+
+  src = fetchurl {
+    url = "https://github.com/RainLoop/rainloop-webmail/releases/download/v${version}/rainloop-community-${version}.zip";
+    sha256 = "sha256-25ScQ2OwSKAuqg8GomqDhpebhzQZjCk57h6MxUNiymc=";
+  };
+
+  prePatch = ''
+    dos2unix ./rainloop/rainloop/v/1.16.0/app/libraries/MailSo/Base/HtmlUtils.php
+  '';
+
+  patches = [
+    ./fix-cve-2022-29360.patch
+  ];
+
+  postPatch = ''
+    unix2dos ./rainloop/rainloop/v/1.16.0/app/libraries/MailSo/Base/HtmlUtils.php
+  '';
+
+  includeScript = writeText "include.php" ''
+    <?php
+
+    /**
+     * @return string
+     */
+    function __get_custom_data_full_path()
+    {
+      $v = getenv('RAINLOOP_DATA_DIR', TRUE);
+      return $v === FALSE ? '${dataPath}' : $v;
+    }
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cp -r rainloop/* $out
+    rm -rf $out/data
+    cp ${includeScript} $out/include.php
+    mkdir $out/data
+    chmod 700 $out/data
+  '';
+
+  meta = {
+    description = "Simple, modern & fast web-based email client";
+    homepage = "https://www.rainloop.net";
+    downloadPage = "https://github.com/RainLoop/rainloop-webmail/releases";
+    license = with lib.licenses; [ agpl3Only ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ das_j ];
+  };
+}
diff --git a/pkgs/by-name/ra/rainloop-standard/fix-cve-2022-29360.patch b/pkgs/by-name/ra/rainloop-standard/fix-cve-2022-29360.patch
new file mode 100644
index 000000000000..5ee7ad1103d6
--- /dev/null
+++ b/pkgs/by-name/ra/rainloop-standard/fix-cve-2022-29360.patch
@@ -0,0 +1,23 @@
+Fetched from https://blog.sonarsource.com/rainloop-emails-at-risk-due-to-code-flaw/
+
+--- a/rainloop/rainloop/v/1.16.0/app/libraries/MailSo/Base/HtmlUtils.php
++++ b/rainloop/rainloop/v/1.16.0/app/libraries/MailSo/Base/HtmlUtils.php
+@@ -239,7 +239,8 @@ class HtmlUtils
+ 				$oWrapHtml->setAttribute($sKey, $sValue);
+ 			}
+ 
+-			$oWrapDom = $oDom->createElement('div', '___xxx___');
++			$rand_str = base64_encode(random_bytes(32));
++			$oWrapDom = $oDom->createElement('div', $rand_str);
+ 			$oWrapDom->setAttribute('data-x-div-type', 'body');
+ 			foreach ($aBodylAttrs as $sKey => $sValue)
+ 			{
+@@ -250,7 +251,7 @@ class HtmlUtils
+ 
+ 			$sWrp = $oDom->saveHTML($oWrapHtml);
+ 
+-			$sResult = \str_replace('___xxx___', $sResult, $sWrp);
++			$sResult = \str_replace($rand_str, $sResult, $sWrp);
+ 		}
+ 
+ 		$sResult = \str_replace(\MailSo\Base\HtmlUtils::$KOS, ':', $sResult);
diff --git a/pkgs/by-name/ra/rainloop-standard/package.nix b/pkgs/by-name/ra/rainloop-standard/package.nix
new file mode 100644
index 000000000000..d1f7260dd1ed
--- /dev/null
+++ b/pkgs/by-name/ra/rainloop-standard/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  writeText,
+  dos2unix,
+  dataPath ? "/var/lib/rainloop",
+}:
+stdenv.mkDerivation rec {
+  pname = "rainloop";
+  version = "1.16.0";
+
+  nativeBuildInputs = [
+    unzip
+    dos2unix
+  ];
+
+  unpackPhase = ''
+    mkdir rainloop
+    unzip -q -d rainloop $src
+  '';
+
+  src = fetchurl {
+    url = "https://github.com/RainLoop/rainloop-webmail/releases/download/v${version}/rainloop-${version}.zip";
+    sha256 = "sha256-aYCwqFqhJEeakn4R0MUDGcSp+M47JbbCrbYaML8aeSs=";
+  };
+
+  prePatch = ''
+    dos2unix ./rainloop/rainloop/v/1.16.0/app/libraries/MailSo/Base/HtmlUtils.php
+  '';
+
+  patches = [
+    ./fix-cve-2022-29360.patch
+  ];
+
+  postPatch = ''
+    unix2dos ./rainloop/rainloop/v/1.16.0/app/libraries/MailSo/Base/HtmlUtils.php
+  '';
+
+  includeScript = writeText "include.php" ''
+    <?php
+
+    /**
+     * @return string
+     */
+    function __get_custom_data_full_path()
+    {
+      $v = getenv('RAINLOOP_DATA_DIR', TRUE);
+      return $v === FALSE ? '${dataPath}' : $v;
+    }
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cp -r rainloop/* $out
+    rm -rf $out/data
+    cp ${includeScript} $out/include.php
+    mkdir $out/data
+    chmod 700 $out/data
+  '';
+
+  meta = {
+    description = "Simple, modern & fast web-based email client";
+    homepage = "https://www.rainloop.net";
+    downloadPage = "https://github.com/RainLoop/rainloop-webmail/releases";
+    license = with lib.licenses; [ unfree ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ das_j ];
+  };
+}
diff --git a/pkgs/servers/rainloop/default.nix b/pkgs/servers/rainloop/default.nix
deleted file mode 100644
index aa67022466f8..000000000000
--- a/pkgs/servers/rainloop/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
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
-        maintainers = with lib.maintainers; [ das_j ];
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40a7918d215f..6565e0dbf1f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1899,11 +1899,6 @@ with pkgs;
 
   steampipePackages = recurseIntoAttrs (callPackage ../tools/misc/steampipe-packages { });
 
-  inherit (callPackages ../servers/rainloop { })
-    rainloop-community
-    rainloop-standard
-    ;
-
   roundcube = callPackage ../servers/roundcube { };
 
   roundcubePlugins = recurseIntoAttrs (callPackage ../servers/roundcube/plugins { });
