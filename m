From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] filesender: 2.57 -> 3.15
Date: Thu, 05 Nov 2026 15:30:37 +0000
Message-ID: <583660.patch.d5f9583905a7@nixpkgs.nixlore.dev>
In-Reply-To: <583660@nixpkgs.nixlore.dev>
References: <583660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583660/commits/d5f9583905a74ef1edb834064f70545cb10909b6
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filesender/package.nix        | 21 ++++--
 .../filesender/separate_mutable_paths.patch   | 69 +++++++++++++------
 2 files changed, 62 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/fi/filesender/package.nix b/pkgs/by-name/fi/filesender/package.nix
index 5d8736839bcb..f444d7ea9a13 100644
--- a/pkgs/by-name/fi/filesender/package.nix
+++ b/pkgs/by-name/fi/filesender/package.nix
@@ -6,21 +6,28 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "filesender";
-  version = "2.57";
+  version = "3.15";
 
   src = fetchFromGitHub {
     owner = "filesender";
     repo = "filesender";
-    tag = "filesender-${finalAttrs.version}";
-    hash = "sha256-I/9Y64jWm7QdQ1yhjCHkLfkKrzV6y0Rp+wkZbDP86fw=";
+    tag = finalAttrs.version;
+    hash = "sha256-IK8r0wqP2tEo1gtH4fPF5/hfXtR7rSwVUJ/Yci98kiY=";
   };
 
   patches = [
-    # /nix/store is read-only, but filesender searches config and logs inside of installation directory.
-    # This patch changes search directories to FILESENDER_CONFIG_DIR and FILESENDER_LOG_DIR environment variables.
+    # /nix/store is read-only, but filesender searches config and logs inside
+    # of installation directory. This patch changes search directories to
+    # `FILESENDER_CONFIG_DIR` and `FILESENDER_LOG_DIR` environment variables.
     ./separate_mutable_paths.patch
   ];
 
+  postPatch = ''
+    # remove broken symlinks
+    rm docker/assets/etc/nginx/sites-enabled/default
+    rm docker/assets/usr/local/sbin/php-fpm-env
+  '';
+
   installPhase = ''
     runHook preInstall
 
@@ -37,7 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Web application for sending large files to other users";
     homepage = "https://filesender.org/";
+    changelog = "https://github.com/filesender/filesender/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ nhnn ];
+    maintainers = [ ];
+    teams = with lib.teams; [ ngi ];
   };
 })
diff --git a/pkgs/by-name/fi/filesender/separate_mutable_paths.patch b/pkgs/by-name/fi/filesender/separate_mutable_paths.patch
index c320e5872168..0ce03f304bfe 100644
--- a/pkgs/by-name/fi/filesender/separate_mutable_paths.patch
+++ b/pkgs/by-name/fi/filesender/separate_mutable_paths.patch
@@ -1,5 +1,5 @@
 diff --git a/classes/utils/Config.class.php b/classes/utils/Config.class.php
-index a4d819bc..318defdf 100644
+index 25d6cff6..be69059d 100644
 --- a/classes/utils/Config.class.php
 +++ b/classes/utils/Config.class.php
 @@ -30,7 +30,7 @@
@@ -11,7 +11,16 @@ index a4d819bc..318defdf 100644
      die('Missing environment');
  }
  
-@@ -116,7 +116,7 @@ class Config
+@@ -93,7 +93,7 @@ class Config
+             return;
+         }
+         if (preg_match('`'.$regex.'`', $matchValue)) {
+-            $extra_config_file = FILESENDER_BASE.'/config/config-' . $extra_config_name . '.php';
++            $extra_config_file = FILESENDER_CONFIG_DIR.'/config-' . $extra_config_name . '.php';
+             if (file_exists($extra_config_file)) {
+                 $config = array();
+                 include_once($extra_config_file);
+@@ -185,7 +185,7 @@ class Config
          }
          
          // Check if main config exists
@@ -20,7 +29,7 @@ index a4d819bc..318defdf 100644
          if (!file_exists($main_config_file)) {
              throw new ConfigFileMissingException($main_config_file);
          }
-@@ -136,7 +136,7 @@ class Config
+@@ -205,7 +205,7 @@ class Config
  
  
          // load password file if it is there
@@ -29,7 +38,7 @@ index a4d819bc..318defdf 100644
          if (file_exists($pass_config_file)) {
              $config = array();
              include_once($pass_config_file);
-@@ -153,7 +153,7 @@ class Config
+@@ -222,7 +222,7 @@ class Config
                  throw new ConfigBadParameterException('virtualhost');
              }
              
@@ -38,16 +47,7 @@ index a4d819bc..318defdf 100644
              if (!file_exists($config_file)) {
                  throw new ConfigFileMissingException($config_file);
              } // Should exist even if empty
-@@ -175,7 +175,7 @@ class Config
-                         }
-                         foreach ($regex_and_configs as $regex => $extra_config_name) {
-                                 if (preg_match('`'.$regex.'`', $auth_attrs[$attr])) {
--                                        $extra_config_file = FILESENDER_BASE.'/config/config-' . $extra_config_name . '.php';
-+                                        $extra_config_file = FILESENDER_CONFIG_DIR.'/config-' . $extra_config_name . '.php';
-                                         if (file_exists($extra_config_file)) {
-                                                 $config = array();
-                                                 include_once($extra_config_file);
-@@ -204,7 +204,7 @@ class Config
+@@ -256,7 +256,7 @@ class Config
          // Load config overrides if any
          $overrides_cfg = self::get('config_overrides');
          if ($overrides_cfg) {
@@ -56,7 +56,7 @@ index a4d819bc..318defdf 100644
              
              $overrides = file_exists($overrides_file) ? json_decode(trim(file_get_contents($overrides_file))) : new StdClass();
              
-@@ -431,7 +431,7 @@ class Config
+@@ -545,7 +545,7 @@ class Config
      public static function getVirtualhosts()
      {
          $virtualhosts = array();
@@ -65,8 +65,30 @@ index a4d819bc..318defdf 100644
              if (!preg_match('`^(.+)\.conf\.php$`', $item, $match)) {
                  continue;
              }
+diff --git a/classes/utils/ConfigPrivate.class.php b/classes/utils/ConfigPrivate.class.php
+index 918f6c80..cbf17dad 100644
+--- a/classes/utils/ConfigPrivate.class.php
++++ b/classes/utils/ConfigPrivate.class.php
+@@ -30,7 +30,7 @@
+  * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
+  */
+ 
+-if (!defined('FILESENDER_BASE')) {        // Require environment (fatal)
++if (!defined('FILESENDER_BASE') || !defined("FILESENDER_CONFIG_DIR")) {        // Require environment (fatal)
+     die('Missing environment');
+ }
+ 
+@@ -51,7 +51,7 @@ class ConfigPrivate
+             return;
+         }
+         self::$config = array();
+-        $config_file = FILESENDER_BASE.'/config/config_private.php';
++        $config_file = FILESENDER_CONFIG_DIR.'/config_private.php';
+         if (file_exists($config_file)) {
+             self::$config = require($config_file);
+         }
 diff --git a/config/csrf-protector-config.php b/config/csrf-protector-config.php
-index 83759ca4..ea4a3173 100755
+index 83759ca4..abf9859c 100644
 --- a/config/csrf-protector-config.php
 +++ b/config/csrf-protector-config.php
 @@ -40,7 +40,7 @@ return array(
@@ -74,25 +96,25 @@ index 83759ca4..ea4a3173 100755
  	 // information
  	"jsUrl" => $config['site_url'] . "/js/csrfprotector.js",
 -	"logDirectory" => FILESENDER_BASE.'/log/',
-+	"logDirectory" => FILESENDER_LOG_DIR,
++	"logDirectory" => FILESENDER_LOG_DIR.'/',
  
          // I found that leaving this with the _ as default
          // caused the implicit token to be stripped
 diff --git a/includes/ConfigDefaults.php b/includes/ConfigDefaults.php
-index 733550e7..8d99b5f0 100644
+index f19682d9..9e27928b 100644
 --- a/includes/ConfigDefaults.php
 +++ b/includes/ConfigDefaults.php
-@@ -224,7 +224,7 @@ $default = array(
+@@ -244,7 +244,7 @@ $default = array(
      'log_facilities' => array(
          array(
              'type' => 'file',
 -            'path' => FILESENDER_BASE.'/log/',
-+            'path' => FILESENDER_LOG_DIR,
++            'path' => FILESENDER_LOG_DIR.'/',
              'rotate' => 'hourly'
          )
      ),
 diff --git a/includes/ConfigValidation.php b/includes/ConfigValidation.php
-index 5c1e7f61..b1fb57e4 100644
+index 92ff1722..233c9b36 100644
 --- a/includes/ConfigValidation.php
 +++ b/includes/ConfigValidation.php
 @@ -31,9 +31,9 @@
@@ -108,7 +130,7 @@ index 5c1e7f61..b1fb57e4 100644
  
  ConfigValidator::addCheck('site_url', 'string');
 diff --git a/includes/init.php b/includes/init.php
-index ba7fa82f..31812c54 100644
+index 2e9547c9..676eac37 100644
 --- a/includes/init.php
 +++ b/includes/init.php
 @@ -35,6 +35,8 @@ if(PHP_INT_SIZE !== 8) {
@@ -120,3 +142,6 @@ index ba7fa82f..31812c54 100644
  
  // Include classes autoloader
  require_once(FILESENDER_BASE.'/classes/autoload.php');
+-- 
+2.54.0
+
