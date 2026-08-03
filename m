From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] loops-server: init at 1.0.0-beta.14
Date: Mon, 03 Aug 2026 18:47:35 +0000
Message-ID: <548899.patch.62badd8edbf9@nixpkgs.nixlore.dev>
In-Reply-To: <548899@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899/commits/62badd8edbf95173437001a4d71a9f109cbefd01
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../disable-hardcoded-https.patch             | 14 +++
 .../make-storage-configurable.patch           | 28 ++++++
 pkgs/by-name/lo/loops-server/package.nix      | 94 +++++++++++++++++++
 3 files changed, 136 insertions(+)
 create mode 100644 pkgs/by-name/lo/loops-server/disable-hardcoded-https.patch
 create mode 100644 pkgs/by-name/lo/loops-server/make-storage-configurable.patch
 create mode 100644 pkgs/by-name/lo/loops-server/package.nix

diff --git a/pkgs/by-name/lo/loops-server/disable-hardcoded-https.patch b/pkgs/by-name/lo/loops-server/disable-hardcoded-https.patch
new file mode 100644
index 000000000000..271b04b2d877
--- /dev/null
+++ b/pkgs/by-name/lo/loops-server/disable-hardcoded-https.patch
@@ -0,0 +1,14 @@
+diff --git a/app/Providers/AppServiceProvider.php b/app/Providers/AppServiceProvider.php
+index b6e86bb6..3aaa3933 100644
+--- a/app/Providers/AppServiceProvider.php
++++ b/app/Providers/AppServiceProvider.php
+@@ -219,6 +219,8 @@ public function boot(): void
+ 
+     protected function configureSecureUrls()
+     {
+-        URL::forceHttps(true);
++        if (config('app.force_https')) {
++            URL::forceHttps(true);
++        }
+     }
+ }
diff --git a/pkgs/by-name/lo/loops-server/make-storage-configurable.patch b/pkgs/by-name/lo/loops-server/make-storage-configurable.patch
new file mode 100644
index 000000000000..b05cb5a495c3
--- /dev/null
+++ b/pkgs/by-name/lo/loops-server/make-storage-configurable.patch
@@ -0,0 +1,28 @@
+diff --git a/config/filesystems.php b/config/filesystems.php
+index 12f6054d..a179e829 100644
+--- a/config/filesystems.php
++++ b/config/filesystems.php
+@@ -52,19 +52,21 @@
+         ],
+ 
+         's3' => [
+-            'driver' => 's3',
++            'driver' => env('AWS_DRIVER', 's3'),
+             'key' => env('AWS_ACCESS_KEY_ID'),
+             'secret' => env('AWS_SECRET_ACCESS_KEY'),
+             'region' => env('AWS_DEFAULT_REGION'),
+             'bucket' => env('AWS_BUCKET'),
+-            'url' => env('AWS_URL'),
++            'url' => env('AWS_URL', env('APP_URL').'/storage'),
+             'endpoint' => env('AWS_ENDPOINT'),
+             'use_path_style_endpoint' => env('AWS_USE_PATH_STYLE_ENDPOINT', false),
++            'root' => env('AWS_ROOT', storage_path('app/public')),
++            'visibility' => env('AWS_VISIBILITY', 'public'),
+             'throw' => false,
+             'options' => [
+                 'request_checksum_calculation' => env('AWS_REQUEST_CHECKSUM_CALCULATION', 'WHEN_SUPPORTED'),
+                 'response_checksum_validation' => env('AWS_RESPONSE_CHECKSUM_VALIDATION', 'WHEN_SUPPORTED'),
+             ],
+         ],
+ 
+         'backupS3' => [
diff --git a/pkgs/by-name/lo/loops-server/package.nix b/pkgs/by-name/lo/loops-server/package.nix
new file mode 100644
index 000000000000..cd9f4e060e03
--- /dev/null
+++ b/pkgs/by-name/lo/loops-server/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  fetchFromGitHub,
+  php,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
+  nix-update-script,
+  nixosTests,
+}:
+
+php.buildComposerProject2 (finalAttrs: {
+  pname = "loops-server";
+  version = "1.0.0-beta.14";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "joinloops";
+    repo = "loops-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oH44zXcRaUuwQINCSKN/0b1aq1WyV1XHEOL+rOeJNNE=";
+  };
+
+  patches = [
+    # Add ability to disable https for testing
+    # See https://github.com/joinloops/loops-server/pull/1431
+    ./disable-hardcoded-https.patch
+    # Make hardcoded s3 usage configurable
+    ./make-storage-configurable.patch
+  ];
+
+  vendorHash = "sha256-fUsGb5ljj48SuFHWUHZsalXhurWsWtgI+eVEZvB799k=";
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-5kl0qsn9c94wL02loFZKwy42AZijYNMRljK26n52MjI=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    npmHooks.npmInstallHook
+  ];
+
+  # npmHooks.npmBuildHook wont work because it gets overriden by
+  # buildComposerProject2 buildPhase
+  postBuild = ''
+    npm run build
+  '';
+
+  postInstall = ''
+    srcDir="$out/share/php/loops-server"
+    mkdir -p $out
+    for item in \
+      app \
+      config \
+      database \
+      lang \
+      public \
+      resources \
+      routes \
+      vendor \
+      artisan \
+      composer.json
+    do
+      cp -r "$srcDir/$item" "$out/$item"
+    done
+
+    cp -r $srcDir/bootstrap $out/bootstrap-static
+    cp -r $srcDir/storage $out/storage-static
+
+    ln -s /run/loops-server/storage $out/storage
+    ln -s /run/loops-server/storage/app/public $out/public/storage
+    ln -s /run/loops-server/storage/app/public/videos $out/public/videos
+    ln -s /run/loops-server/.env $out/.env
+    ln -s /run/loops-server $out/bootstrap
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) loops-server; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Federated short video sharing platform";
+    changelog = "https://github.com/joinloops/loops-server/releases/tag/v${finalAttrs.version}";
+    homepage = "https://joinloops.org";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.onny ];
+    teams = [ lib.teams.ngi ];
+    platforms = php.meta.platforms;
+  };
+})
