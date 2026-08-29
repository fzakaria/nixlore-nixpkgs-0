From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grocy: 4.6.0 -> 4.7.1
Date: Sat, 29 Aug 2026 22:09:23 +0000
Message-ID: <557835.patch.b48b9cb06b05@nixpkgs.nixlore.dev>
In-Reply-To: <557835@nixpkgs.nixlore.dev>
References: <557835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557835/commits/b48b9cb06b0560549bd2d28279b1a11d048195a2
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://grocy.info/changelog#4.7.0
changelog: https://grocy.info/changelog#4.7.1
---
 nixos/tests/grocy.nix                         | 14 ++--
 .../0001-Define-configs-with-env-vars.patch   | 64 ++++++++-----------
 ...-config-file-as-it-s-stored-in-etc-g.patch | 18 +++---
 pkgs/by-name/gr/grocy/package.nix             |  8 +--
 4 files changed, 43 insertions(+), 61 deletions(-)

diff --git a/nixos/tests/grocy.nix b/nixos/tests/grocy.nix
index 1df958fb9f44..f02777730dcb 100644
--- a/nixos/tests/grocy.nix
+++ b/nixos/tests/grocy.nix
@@ -32,21 +32,17 @@
     machine.succeed("curl -sSf http://localhost/")
 
     machine.succeed(
-        "curl -c cookies -sSf -X POST http://localhost/login -d 'username=admin&password=admin'"
-    )
-
-    cookie = machine.succeed(
-        "grep -v '^#' cookies | awk '{ print $7 }' | sed -e '/^$/d' | perl -pe 'chomp'"
+        "curl --cookie-jar cookies.txt -sSf -X POST http://localhost/login -d 'username=admin&password=admin'"
     )
 
     machine.succeed(
-        f"curl -sSf -X POST http://localhost/api/objects/tasks -b 'grocy_session={cookie}' "
+        "curl -sSf -X POST http://localhost/api/objects/tasks --cookie cookies.txt "
         + '-d \'{"assigned_to_user_id":1,"name":"Test Task","due_date":"1970-01-01"}\'''
         + " --header 'Content-Type: application/json'"
     )
 
     task_name = machine.succeed(
-        f"curl -sSf http://localhost/api/tasks -b 'grocy_session={cookie}' --header 'Accept: application/json' | jq '.[].name' | xargs echo | perl -pe 'chomp'"
+        "curl -sSf http://localhost/api/tasks --cookie cookies.txt --header 'Accept: application/json' | jq '.[].name' | xargs echo | perl -pe 'chomp'"
     )
 
     assert task_name == "Test Task"
@@ -62,7 +58,7 @@
     )
 
     machine.succeed(
-        f"curl -sSf -X 'PUT' -b 'grocy_session={cookie}' "
+        "curl -sSf -X 'PUT' --cookie cookies.txt "
         + f" 'http://localhost/api/files/equipmentmanuals/{file_name_base64_urlencode}' "
         + "  --header 'Accept: */*' "
         + "  --header 'Content-Type: application/octet-stream' "
@@ -70,7 +66,7 @@
     )
 
     machine.succeed(
-        f"curl -sSf -X 'GET' -b 'grocy_session={cookie}' "
+        "curl -sSf -X 'GET' --cookie cookies.txt "
         + f" 'http://localhost/api/files/equipmentmanuals/{file_name_base64_urlencode}' "
         + "  --header 'Accept: application/octet-stream' "
         + f" | cmp /tmp/{file_name}"
diff --git a/pkgs/by-name/gr/grocy/0001-Define-configs-with-env-vars.patch b/pkgs/by-name/gr/grocy/0001-Define-configs-with-env-vars.patch
index c8e5244c038a..5fe14e3f9003 100644
--- a/pkgs/by-name/gr/grocy/0001-Define-configs-with-env-vars.patch
+++ b/pkgs/by-name/gr/grocy/0001-Define-configs-with-env-vars.patch
@@ -1,21 +1,20 @@
-From 4c9e6a687162729f96a2de428aa19058c04efe2b Mon Sep 17 00:00:00 2001
+From 87c28a017c7ae3d7512456951228df04c72394c9 Mon Sep 17 00:00:00 2001
 From: Chris Moultrie <tebriel@frodux.in>
-Date: Sat, 7 Mar 2026 10:51:40 -0500
+Date: Fri, 4 Sep 2026 17:11:17 -0400
 Subject: [PATCH 1/2] Define configs with env vars
 
 ---
- app.php                           | 8 ++++----
- controllers/BaseApiController.php | 2 +-
- services/DatabaseService.php      | 2 +-
- services/FilesService.php         | 2 +-
- services/StockService.php         | 2 +-
- 5 files changed, 8 insertions(+), 8 deletions(-)
+ app.php                               | 8 ++++----
+ controllers/Api/BaseApiController.php | 2 +-
+ services/DatabaseService.php          | 2 +-
+ services/FilesService.php             | 2 +-
+ 4 files changed, 7 insertions(+), 7 deletions(-)
 
 diff --git a/app.php b/app.php
-index 9224796a..da5c2357 100644
+index 73515c75..59d6397a 100644
 --- a/app.php
 +++ b/app.php
-@@ -12,7 +12,7 @@ use Slim\Factory\AppFactory;
+@@ -11,7 +11,7 @@ use Slim\Factory\AppFactory;
  require_once __DIR__ . '/packages/autoload.php';
  
  // Load config files
@@ -33,7 +32,7 @@ index 9224796a..da5c2357 100644
  if (!file_exists($viewcachePath))
  {
  	mkdir($viewcachePath);
-@@ -84,7 +84,7 @@ $app = AppFactory::create();
+@@ -89,7 +89,7 @@ $app = AppFactory::create();
  $container = $app->getContainer();
  $container->set('view', function (Container $container)
  {
@@ -42,20 +41,20 @@ index 9224796a..da5c2357 100644
  });
  
  $container->set('UrlManager', function (Container $container)
-@@ -126,7 +126,7 @@ $errorMiddleware->setDefaultErrorHandler(
- 
- $app->add(new CorsMiddleware($app->getResponseFactory()));
+@@ -121,7 +121,7 @@ $app->addRoutingMiddleware();
+ $errorMiddleware = $app->addErrorMiddleware(true, false, false);
+ $errorMiddleware->setDefaultErrorHandler(new ExceptionController($container, $app->getResponseFactory()));
  
 -$app->getRouteCollector()->setCacheFile(GROCY_DATAPATH . '/viewcache/route_cache.php');
 +$app->getRouteCollector()->setCacheFile(getenv('GROCY_CACHE_DIR') . '/route_cache.php');
  
  ob_clean(); // No response output before here
  $app->run();
-diff --git a/controllers/BaseApiController.php b/controllers/BaseApiController.php
-index 5941e348..9283ba93 100644
---- a/controllers/BaseApiController.php
-+++ b/controllers/BaseApiController.php
-@@ -162,7 +162,7 @@ class BaseApiController extends BaseController
+diff --git a/controllers/Api/BaseApiController.php b/controllers/Api/BaseApiController.php
+index 5513cbff..a6f6f3ba 100644
+--- a/controllers/Api/BaseApiController.php
++++ b/controllers/Api/BaseApiController.php
+@@ -165,7 +165,7 @@ class BaseApiController extends BaseController
  		if (self::$htmlPurifierInstance == null)
  		{
  			$htmlPurifierConfig = \HTMLPurifier_Config::createDefault();
@@ -65,10 +64,10 @@ index 5941e348..9283ba93 100644
  			$htmlPurifierConfig->set('Attr.EnableID', true);
  			$htmlPurifierConfig->set('HTML.SafeIframe', true);
 diff --git a/services/DatabaseService.php b/services/DatabaseService.php
-index 0b6672fb..94bb9412 100644
+index 6e116568..3e35d542 100644
 --- a/services/DatabaseService.php
 +++ b/services/DatabaseService.php
-@@ -145,6 +145,6 @@ class DatabaseService
+@@ -150,6 +150,6 @@ class DatabaseService
  			return GROCY_DATAPATH . '/grocy_' . $dbSuffix . '.db';
  		}
  
@@ -77,31 +76,18 @@ index 0b6672fb..94bb9412 100644
  	}
  }
 diff --git a/services/FilesService.php b/services/FilesService.php
-index 113a6478..61568bc6 100644
+index b9e6dc6d..26795be3 100644
 --- a/services/FilesService.php
 +++ b/services/FilesService.php
-@@ -10,7 +10,7 @@ class FilesService extends BaseService
- 
- 	public function __construct()
+@@ -12,7 +12,7 @@ class FilesService extends BaseService
  	{
+ 		parent::__construct();
+ 
 -		$this->StoragePath = GROCY_DATAPATH . '/storage';
 +		$this->StoragePath = getenv('GROCY_STORAGE_DIR');
  		if (!file_exists($this->StoragePath))
  		{
  			mkdir($this->StoragePath);
-diff --git a/services/StockService.php b/services/StockService.php
-index da27dacc..ffe714ec 100644
---- a/services/StockService.php
-+++ b/services/StockService.php
-@@ -1784,7 +1784,7 @@ class StockService extends BaseService
- 
- 		// User plugins take precedence
- 		$standardPluginPath = __DIR__ . "/../plugins/$pluginName.php";
--		$userPluginPath = GROCY_DATAPATH . "/plugins/$pluginName.php";
-+ 		$userPluginPath = getenv('GROCY_PLUGIN_DIR') . "/$pluginName.php";
- 		if (file_exists($userPluginPath))
- 		{
- 			require_once $userPluginPath;
 -- 
-2.51.2
+2.54.0
 
diff --git a/pkgs/by-name/gr/grocy/0002-Remove-check-for-config-file-as-it-s-stored-in-etc-g.patch b/pkgs/by-name/gr/grocy/0002-Remove-check-for-config-file-as-it-s-stored-in-etc-g.patch
index 44e1d64cf36d..34568c205b4e 100644
--- a/pkgs/by-name/gr/grocy/0002-Remove-check-for-config-file-as-it-s-stored-in-etc-g.patch
+++ b/pkgs/by-name/gr/grocy/0002-Remove-check-for-config-file-as-it-s-stored-in-etc-g.patch
@@ -1,6 +1,6 @@
-From ecb28fe2fc0527957c41651cd53e7af4b3cc9047 Mon Sep 17 00:00:00 2001
+From 0e9b99fff2ce1cfebcce08258bf05d3620be5540 Mon Sep 17 00:00:00 2001
 From: Chris Moultrie <tebriel@frodux.in>
-Date: Sat, 7 Mar 2026 10:52:29 -0500
+Date: Fri, 4 Sep 2026 17:12:22 -0400
 Subject: [PATCH 2/2] Remove check for config-file as it's stored in /etc/grocy
 
 ---
@@ -8,17 +8,17 @@ Subject: [PATCH 2/2] Remove check for config-file as it's stored in /etc/grocy
  1 file changed, 1 deletion(-)
 
 diff --git a/helpers/PrerequisiteChecker.php b/helpers/PrerequisiteChecker.php
-index dbc9c138..cd7d2526 100644
+index 8688c5a4..d346f876 100644
 --- a/helpers/PrerequisiteChecker.php
 +++ b/helpers/PrerequisiteChecker.php
 @@ -20,7 +20,6 @@ class PrerequisiteChecker
  	public function checkRequirements()
  	{
- 		self::checkForPhpVersion();
--		self::checkForConfigFile();
- 		self::checkForConfigDistFile();
- 		self::checkForComposer();
- 		self::checkForPhpExtensions();
+ 		self::CheckPhpVersion();
+-		self::CheckConfigFile();
+ 		self::CheckConfigDistFile();
+ 		self::CheckComposer();
+ 		self::CheckPhpExtensions();
 -- 
-2.51.2
+2.54.0
 
diff --git a/pkgs/by-name/gr/grocy/package.nix b/pkgs/by-name/gr/grocy/package.nix
index ed99074a26b1..7f755a323f0a 100644
--- a/pkgs/by-name/gr/grocy/package.nix
+++ b/pkgs/by-name/gr/grocy/package.nix
@@ -12,22 +12,22 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "grocy";
-  version = "4.6.0";
+  version = "4.7.1";
 
   src = fetchFromGitHub {
     owner = "grocy";
     repo = "grocy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qdN+stXuwChv6IaFSX2SrSdej7Id/M0UaO2cggAvWdc=";
+    hash = "sha256-WhGXMQfc8yHc2B8YBuoVhGjj33Uj8NOdM1hG48bPBrg=";
   };
 
   # Upstream composer.json file is missing the name, description and license fields
   composerStrictValidation = false;
-  vendorHash = "sha256-xoPO/LAvMcpvx2sszSj3K9p09izeW1l67KYwpydMdNI=";
+  vendorHash = "sha256-mxZcRga2mUyZPyvy77H5INF8tDr/UEj4hw+DhIL9o6M=";
 
   offlineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-48+u0NYZZiYvP2ADAkRdL079wmjWMHwPHi8rlDP41Eo=";
+    hash = "sha256-NnAhw53Ojh0VGWOkwlOoN8mm7/BOUutgV87/Z14dfxg=";
   };
 
   nativeBuildInputs = [
