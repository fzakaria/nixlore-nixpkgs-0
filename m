From: "Jordy Alkema" <6128820+jordycoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] leantime: init at 3.6.2
Date: Fri, 06 Feb 2026 16:39:33 +0000
Message-ID: <487681.patch.1764da561948@nixpkgs.nixlore.dev>
In-Reply-To: <487681@nixpkgs.nixlore.dev>
References: <487681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487681/commits/1764da5619483e695eca9ca10a3d65ceae1a136f
X-GitHub-Login: jordycoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leantime/package.nix     | 61 +++++++++++++++++++++
 pkgs/by-name/le/leantime/storage.patch   | 69 ++++++++++++++++++++++++
 pkgs/by-name/le/leantime/userfiles.patch | 43 +++++++++++++++
 3 files changed, 173 insertions(+)
 create mode 100644 pkgs/by-name/le/leantime/package.nix
 create mode 100644 pkgs/by-name/le/leantime/storage.patch
 create mode 100644 pkgs/by-name/le/leantime/userfiles.patch

diff --git a/pkgs/by-name/le/leantime/package.nix b/pkgs/by-name/le/leantime/package.nix
new file mode 100644
index 000000000000..60eac2eec563
--- /dev/null
+++ b/pkgs/by-name/le/leantime/package.nix
@@ -0,0 +1,61 @@
+{
+  php,
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  pkgs,
+  nodejs,
+}:
+
+let
+  version = "v3.6.2";
+  src = fetchFromGitHub {
+    owner = "Leantime";
+    repo = "leantime";
+    tag = version;
+    hash = "sha256-Fzm0UwqbC3MpD3rVHOuSaYpcd9NXWiaXbaSCFhWwVyA=";
+  };
+  nodePkg = buildNpmPackage {
+    pname = "leantime-assets";
+    inherit version;
+    inherit src;
+    npmDepsHash = "sha256-5krmSWY8Pl9Y4V4ILvx6+BT4Bn26ybuLa0MlMayILAo=";
+    npmFlags = [
+      "--legacy-peer-deps"
+    ];
+    dontNpmBuild = true;
+    buildPhase = ''
+       export PATH="$PWD/node_modules/.bin:$PATH"
+
+      ./node_modules/.bin/mix
+    '';
+    installPhase = ''
+      mkdir -p $out/public
+      cp -r public/* $out/public
+    '';
+  };
+in
+php.buildComposerProject2 (finalAttrs: {
+  pname = "leantime";
+  version = version;
+  inherit src;
+
+  patches = [
+    ./storage.patch
+    ./userfiles.patch
+  ];
+
+  vendorHash = "sha256-hZxwO/fojh2r6kB3t81Jg37iMujNqqaWI+u64Q15Jj4=";
+
+  postInstall = ''
+    rm -rf $out/share/php/leantime/public
+    cp -r ${nodePkg}/public $out/share/php/leantime
+  '';
+
+  meta = {
+    description = "An open source project management system";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://leantime.io";
+    maintainers = with lib.maintainers; [ jordycoding ];
+  };
+})
diff --git a/pkgs/by-name/le/leantime/storage.patch b/pkgs/by-name/le/leantime/storage.patch
new file mode 100644
index 000000000000..1b6a0d56bc82
--- /dev/null
+++ b/pkgs/by-name/le/leantime/storage.patch
@@ -0,0 +1,69 @@
+diff --git a/app/Core/Application.php b/app/Core/Application.php
+index 5fecfd9af..97a3a6ff2 100644
+--- a/app/Core/Application.php
++++ b/app/Core/Application.php
+@@ -42,14 +42,14 @@ class Application extends \Illuminate\Foundation\Application
+         }
+ 
+         // Our folder structure is different and we shall not bow to the bourgeoisie
+-        $this->useAppPath($this->basePath.'/app');
+-        $this->useConfigPath($this->basePath.'/config');
+-        $this->useEnvironmentPath($this->basePath.'/config');
+-        $this->useBootstrapPath($this->basePath.'/bootstrap');
+-        $this->usePublicPath($this->basePath.'/public');
+-        $this->useStoragePath($this->basePath.'/storage');
+-        $this->useLangPath($this->basePath.'/app/Language');
+-        $this->useDatabasePath($this->basePath.'/database');
++        $this->useAppPath($this->basePath . '/app');
++        $this->useConfigPath($this->basePath . '/config');
++        $this->useEnvironmentPath($this->basePath . '/config');
++        $this->useBootstrapPath($_ENV["APP_DATA_PATH"] . '/bootstrap');
++        $this->usePublicPath($this->basePath . '/public');
++        $this->useStoragePath($_ENV["APP_DATA_PATH"] . '/storage');
++        $this->useLangPath($this->basePath . '/app/Language');
++        $this->useDatabasePath($this->basePath . '/database');
+ 
+         $this->registerBaseBindings();
+         $this->registerBaseServiceProviders();
+@@ -59,7 +59,6 @@ class Application extends \Illuminate\Foundation\Application
+         $this->registerLeantimeAliases();
+ 
+         $this->registerLaravelCloudServices();
+-
+     }
+ 
+     /**
+@@ -85,11 +84,13 @@ class Application extends \Illuminate\Foundation\Application
+ 
+     public function registerLeantimeAliases()
+     {
+-        foreach ([
+-            'app' => [self::class, \Illuminate\Contracts\Container\Container::class, Application::class, \Illuminate\Contracts\Foundation\Application::class, \Psr\Container\ContainerInterface::class],
+-            'config' => [Environment::class, \Illuminate\Config\Repository::class, \Illuminate\Contracts\Config\Repository::class],
+-            'request' => [IncomingRequest::class, ApiRequest::class, \Leantime\Core\Console\CliRequest::class, \Illuminate\Http\Request::class,  \Symfony\Component\HttpFoundation\Request::class],
+-        ] as $key => $aliases) {
++        foreach (
++            [
++                'app' => [self::class, \Illuminate\Contracts\Container\Container::class, Application::class, \Illuminate\Contracts\Foundation\Application::class, \Psr\Container\ContainerInterface::class],
++                'config' => [Environment::class, \Illuminate\Config\Repository::class, \Illuminate\Contracts\Config\Repository::class],
++                'request' => [IncomingRequest::class, ApiRequest::class, \Leantime\Core\Console\CliRequest::class, \Illuminate\Http\Request::class,  \Symfony\Component\HttpFoundation\Request::class],
++            ] as $key => $aliases
++        ) {
+             foreach ($aliases as $alias) {
+                 $this->alias($key, $alias);
+             }
+@@ -97,7 +98,6 @@ class Application extends \Illuminate\Foundation\Application
+ 
+         $this->alias(HttpKernel::class, \Illuminate\Foundation\Http\Kernel::class);
+         $this->alias(ConsoleKernel::class, \Illuminate\Foundation\Console\Kernel::class);
+-
+     }
+ 
+     // Boot with Leantime event dispatcher
+@@ -120,6 +120,5 @@ class Application extends \Illuminate\Foundation\Application
+         parent::boot();
+ 
+         self::dispatchEvent('afterBootingServiceProviders');
+-
+     }
+ }
diff --git a/pkgs/by-name/le/leantime/userfiles.patch b/pkgs/by-name/le/leantime/userfiles.patch
new file mode 100644
index 000000000000..d90c4ca5512b
--- /dev/null
+++ b/pkgs/by-name/le/leantime/userfiles.patch
@@ -0,0 +1,43 @@
+diff --git a/app/Core/Configuration/laravelConfig.php b/app/Core/Configuration/laravelConfig.php
+index ac6b6d9e4..bb9a189c3 100644
+--- a/app/Core/Configuration/laravelConfig.php
++++ b/app/Core/Configuration/laravelConfig.php
+@@ -160,7 +160,7 @@ return [
+         'disks' => [
+             'local' => [
+                 'driver' => 'local',
+-                'root' => base_path('userfiles'),
++                'root' => $_ENV["APP_DATA_PATH"] . "/userfiles",
+                 'serve' => true,
+                 'throw' => false,
+                 'report' => false,
+@@ -168,8 +168,8 @@ return [
+             ],
+             'public' => [
+                 'driver' => 'local',
+-                'root' => public_path('userfiles'),
+-                'url' => env('LEAN_APP_URL').'/userfiles',
++                'root' => $_ENV["APP_DATA_PATH"] . "/publicfiles",
++                'url' => env('LEAN_APP_URL') . '/userfiles',
+                 'visibility' => 'public',
+                 'throw' => false,
+                 'report' => false,
+@@ -653,8 +653,7 @@ return [
+                 'driver' => 'leantime',
+                 'provider' => 'leantimeUsers',
+             ],
+-            'sanctum' => [
+-            ],
++            'sanctum' => [],
+             'jsonRpc' => [
+                 'driver' => 'jsonRpc',
+                 'provider' => 'leantimeUsers',
+@@ -678,7 +677,7 @@ return [
+ 
+         // The release version of your application
+         // Example with dynamic git hash: trim(exec('git --git-dir ' . base_path('.git') . ' log --pretty="%h" -n1 HEAD'))
+-        'release' => 'leantime-backend@'.get_release_version(),
++        'release' => 'leantime-backend@' . get_release_version(),
+ 
+         // When left empty or `null` the Laravel environment will be used (usually discovered from `APP_ENV` in your `.env`)
+         'environment' => env('LEAN_ENV', 'dev'),
