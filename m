From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 13:28:20 +0000
Message-ID: <544859.patch.f696eba92a91@nixpkgs.nixlore.dev>
In-Reply-To: <544859@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859/commits/f696eba92a91018897b68eeaa3f740dc8f0043b9
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/paperless-ngx/paperless-ngx/compare/v2.20.15...v3.0.4
Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.0.0
Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.0.1
Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.0.2
Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.0.3
Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.0.4
---
 .../manual/release-notes/rl-2611.section.md   |   5 +
 nixos/modules/services/misc/paperless.nix     | 117 +++++++++++-------
 pkgs/by-name/pa/paperless-ngx/frontend.nix    |  10 +-
 pkgs/by-name/pa/paperless-ngx/package.nix     |  97 +++++++--------
 4 files changed, 130 insertions(+), 99 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2b7750602776..6c3a2d8bb237 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -69,6 +69,11 @@
   Deployments running the server and worker in the same network namespace must also set at least the worker
   `AUTHENTIK_LISTEN__HTTP` address so that the server and worker do not bind to the same address.
 
+- `services.paperless` has been updated to paperless-ngx 3.0, a major release; review the [upstream v3 migration guide](https://docs.paperless-ngx.com/migration-v3/) before upgrading.
+  - paperless-ngx 3 requires a non-default `PAPERLESS_SECRET_KEY`. The module now generates one automatically, reusing the key from earlier NixOS releases so existing sessions keep working; a key set via `environmentFile` still takes precedence.
+  - The full-text search backend changed from Whoosh to Tantivy. The search index is rebuilt automatically on the first start after upgrading, which can take a while for large document sets.
+  - Some settings changed or were removed (for example, an external database now needs an explicit `PAPERLESS_DBENGINE`); review your `services.paperless.settings` against the migration guide.
+
 - `services.alps` has been rewritten, see [upstream repository](https://github.com/migadu/alps) for configuration.
 
 - Support for the legacy U‐Boot image format has been removed from the initrd generators, as it is deprecated upstream and no longer used by any platform in Nixpkgs.
diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index bfe8b651b350..59d1f1af9867 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -16,6 +16,10 @@ let
   enableRedis = !(cfg.settings ? PAPERLESS_REDIS);
   redisServer = config.services.redis.servers.paperless;
 
+  # Runtime-generated PAPERLESS_SECRET_KEY (see paperless-secret-key.service),
+  # shared with every service and the paperless-manage wrapper via EnvironmentFile.
+  secretKeyFile = "${cfg.dataDir}/nixos-paperless-secret-key.env";
+
   env = {
     PAPERLESS_DATA_DIR = cfg.dataDir;
     PAPERLESS_MEDIA_ROOT = cfg.mediaDir;
@@ -33,6 +37,10 @@ let
   // lib.optionalAttrs enableRedis {
     PAPERLESS_REDIS = "unix://${redisServer.unixSocket}";
   }
+  // lib.optionalAttrs (cfg.settings.PAPERLESS_AI_ENABLED or true) {
+    NLTK_DATA = cfg.package.nltkDataDir;
+    TIKTOKEN_CACHE_DIR = cfg.package.tiktokenCacheDir;
+  }
   // lib.optionalAttrs (cfg.settings.PAPERLESS_ENABLE_NLTK or true) {
     PAPERLESS_NLTK_DIR = cfg.package.nltkDataDir;
   }
@@ -53,6 +61,9 @@ let
     set -o allexport # Export the following env vars
     ${lib.toShellVars env}
     ${lib.optionalString (cfg.environmentFile != null) "source ${cfg.environmentFile}"}
+    if [[ -z "''${PAPERLESS_SECRET_KEY:-}" && -e '${secretKeyFile}' ]]; then
+      source '${secretKeyFile}'
+    fi
 
     cd '${cfg.dataDir}'
     sudo=exec
@@ -79,7 +90,10 @@ let
     CapabilityBoundingSet = "";
     # ProtectClock adds DeviceAllow=char-rtc r
     DeviceAllow = "";
-    EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+    EnvironmentFile = [
+      secretKeyFile
+    ]
+    ++ lib.optional (cfg.environmentFile != null) cfg.environmentFile;
     LockPersonality = true;
     MemoryDenyWriteExecute = true;
     NoNewPrivileges = true;
@@ -465,10 +479,60 @@ in
           in
           {
             "${cfg.dataDir}".d = defaultRule;
+            # v3's Tantivy backend, unlike the old Whoosh one, does not create its
+            # index dir on demand and the reindex command aborts without it.
+            "${cfg.dataDir}/index".d = defaultRule;
             "${cfg.mediaDir}".d = defaultRule;
             "${cfg.consumptionDir}".d = if cfg.consumptionDirIsPublic then { mode = "777"; } else defaultRule;
           };
 
+        # v3 refuses the default PAPERLESS_SECRET_KEY. Generate one on first start,
+        # reusing the key from older NixOS releases so existing sessions survive the
+        # upgrade; all services load it via EnvironmentFile (see defaultServiceConfig).
+        systemd.services.paperless-secret-key = {
+          description = "Paperless secret key generator";
+          before = [
+            "paperless-consumer.service"
+            "paperless-scheduler.service"
+            "paperless-task-queue.service"
+            "paperless-web.service"
+          ];
+          requiredBy = [
+            "paperless-consumer.service"
+            "paperless-scheduler.service"
+            "paperless-task-queue.service"
+            "paperless-web.service"
+          ];
+          unitConfig.RequiresMountsFor = [ cfg.dataDir ];
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            User = cfg.user;
+            Group = config.users.users.${cfg.user}.group;
+            UMask = "0077";
+            Slice = "system-paperless.slice";
+            EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+          };
+          script = ''
+            if [[ -z "''${PAPERLESS_SECRET_KEY:-}" && ! -e '${secretKeyFile}' ]]; then
+              # Legacy value-only key file (NixOS < 25.11).
+              legacyKeyFile='${cfg.dataDir}/nixos-paperless-secret-key'
+              if [[ -e "$legacyKeyFile" ]]; then
+                key=$(cat "$legacyKeyFile")
+              else
+                key=$(tr -dc A-Za-z0-9 < /dev/urandom | head -c64)
+              fi
+              printf 'PAPERLESS_SECRET_KEY=%s\n' "$key" > '${secretKeyFile}'
+            fi
+
+            # If PAPERLESS_SECRET_KEY is supplied via cfg.environmentFile, we still must create an empty file,
+            # as otherwise the other system services will not start.
+            if [[ ! -e '${secretKeyFile}' ]]; then
+              touch '${secretKeyFile}'
+            fi
+          '';
+        };
+
         systemd.services.paperless-scheduler = {
           description = "Paperless Celery Beat";
           wantedBy = [ "multi-user.target" ];
@@ -499,24 +563,14 @@ in
               version=$(cat "$versionFile" 2>/dev/null || echo 0)
 
               if [[ $version != ${cfg.package.version} ]]; then
-                ${cfg.package}/bin/paperless-ngx migrate
-
-                # Parse old version string format for backwards compatibility
-                version=$(echo "$version" | grep -ohP '[^-]+$')
-
-                versionLessThan() {
-                  target=$1
-                  [[ $({ echo "$version"; echo "$target"; } | sort -V | head -1) != "$target" ]]
-                }
+                ${lib.getExe cfg.package} migrate
+                echo ${cfg.package.version} > "$versionFile"
+              fi
 
-                if versionLessThan 1.12.0; then
-                  # Reindex documents as mentioned in https://github.com/paperless-ngx/paperless-ngx/releases/tag/v1.12.1
-                  echo "Reindexing documents, to allow searching old comments. Required after the 1.12.x upgrade."
-                  ${cfg.package}/bin/paperless-ngx document_index reindex
-                fi
-
-              echo ${cfg.package.version} > "$versionFile"
-            fi
+              # mirror upstream's init-search-index service
+              # `--if-needed` makes this a fast no-op if the index is up-to-date,
+              # and automatically migrates when needed (e.g. with v2 -> v3 swapping from Whoosh to Tantivy)
+              ${lib.getExe cfg.package} document_index reindex --if-needed --no-progress-bar
 
             if ${lib.boolToString (cfg.passwordFile != null)} || [[ -n $PAPERLESS_ADMIN_PASSWORD ]]; then
               export PAPERLESS_ADMIN_USER="''${PAPERLESS_ADMIN_USER:-admin}"
@@ -528,7 +582,7 @@ in
               superuserStateFile="${cfg.dataDir}/superuser-state"
 
               if [[ $(cat "$superuserStateFile" 2>/dev/null) != "$superuserState" ]]; then
-                ${cfg.package}/bin/paperless-ngx manage_superuser
+                ${lib.getExe cfg.package} manage_superuser
                 echo "$superuserState" > "$superuserStateFile"
               fi
             fi
@@ -570,7 +624,7 @@ in
           ++ lib.optional cfg.database.createLocally "postgresql.target";
           serviceConfig = defaultServiceConfig // {
             User = cfg.user;
-            ExecStart = "${cfg.package}/bin/paperless-ngx document_consumer";
+            ExecStart = "${lib.getExe cfg.package} document_consumer";
             Restart = "on-failure";
             PrivateNetwork = cfg.database.createLocally; # defaultServiceConfig enables this by default, needs to be disabled for remote DBs
           };
@@ -590,30 +644,9 @@ in
             "paperless-scheduler.service"
           ]
           ++ lib.optional cfg.database.createLocally "postgresql.target";
-          # Setup PAPERLESS_SECRET_KEY.
-          # If this environment variable is left unset, paperless-ngx defaults
-          # to a well-known value, which is insecure.
-          script =
-            let
-              secretKeyFile = "${cfg.dataDir}/nixos-paperless-secret-key";
-            in
-            ''
-              if [[ ! -f '${secretKeyFile}' ]]; then
-                (
-                  umask 0377
-                  tr -dc A-Za-z0-9 < /dev/urandom | head -c64 | ${pkgs.moreutils}/bin/sponge '${secretKeyFile}'
-                )
-              fi
-              PAPERLESS_SECRET_KEY="$(cat '${secretKeyFile}')"
-              export PAPERLESS_SECRET_KEY
-              if [[ ! $PAPERLESS_SECRET_KEY ]]; then
-                echo "PAPERLESS_SECRET_KEY is empty, refusing to start."
-                exit 1
-              fi
-              exec ${lib.getExe cfg.package.python.pkgs.granian} --interface asginl --ws "paperless.asgi:application"
-            '';
           serviceConfig = defaultServiceConfig // {
             User = cfg.user;
+            ExecStart = "${lib.getExe cfg.package.python.pkgs.granian} --interface asginl --ws paperless.asgi:application";
             Restart = "on-failure";
 
             LimitNOFILE = 65536;
diff --git a/pkgs/by-name/pa/paperless-ngx/frontend.nix b/pkgs/by-name/pa/paperless-ngx/frontend.nix
index 20f2843c7793..94f006614dd9 100644
--- a/pkgs/by-name/pa/paperless-ngx/frontend.nix
+++ b/pkgs/by-name/pa/paperless-ngx/frontend.nix
@@ -7,7 +7,6 @@
   nodejs,
   node-gyp,
   pkg-config,
-  python3,
   pango,
   giflib,
   xcbuild,
@@ -27,8 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit pnpm;
     inherit (finalAttrs) pname version src;
-    fetcherVersion = 3;
-    hash = "sha256-HO+IDNB3NXWgvV0cvZ5zx46JuXv6Tgroz+YfVump5MA=";
+    fetcherVersion = 4;
+    hash = "sha256-Q7JA5fDtdLiuhzwISBRyUtP541jtdsNpKMrEfbvy+rg=";
   };
 
   nativeBuildInputs = [
@@ -37,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     pnpmConfigHook
     pnpm
-    python3
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     xcbuild
@@ -56,10 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    pushd node_modules/canvas
-    node-gyp rebuild
-    popd
-
     # cat forcefully disables angular cli's spinner which doesn't work with nix' tty which is 0x0
     pnpm run build --configuration production | cat
 
diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 3b4b18392ed1..8dcec18e7e32 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -2,8 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchPypi,
-  fetchpatch,
+  fetchurl,
+  linkFarm,
   callPackage,
   nixosTests,
   gettext,
@@ -28,20 +28,8 @@ let
   defaultPythonPackageOverrides = final: prev: {
     django = prev.django_5;
 
-    fido2 = prev.fido2.overridePythonAttrs {
-      version = "1.2.0";
-
-      src = fetchPypi {
-        pname = "fido2";
-        version = "1.2.0";
-        hash = "sha256-45+VkgEi1kKD/aXlWB2VogbnBPpChGv6RmL4aqDTMzs=";
-      };
-
-      pytestFlags = [ ];
-    };
-
     # tesseract5 may be overwritten in the paperless module and we need to propagate that to make the closure reduction effective
-    ocrmypdf = prev.ocrmypdf_16.override { tesseract = tesseract5; };
+    ocrmypdf = prev.ocrmypdf.override { tesseract = tesseract5; };
   };
 
   pythonPackages = python313Packages.overrideScope (
@@ -61,41 +49,39 @@ let
   ];
 
   nltkDataDir = symlinkJoin {
-    name = "paperless_ngx_nltk_data";
+    name = "paperless-ngx-nltk-data";
     paths = with nltk-data; [
       punkt-tab
       snowball-data
       stopwords
     ];
   };
+
+  # The paperless_ai want tiktoken's cl100k_base tokenizer. If not provided, they would try to download them and fail.
+  # Seed tiktoken's on-disk cache instead so the tests can run and succeed offline; it keys cached files by sha1 of the download URL.
+  tiktokenCacheDir = linkFarm "paperless-ngx-tiktoken-cache" [
+    {
+      name = "9b5ad71b2ce5302211f9c61530b329a4922fc6a4";
+      path = fetchurl {
+        url = "https://web.archive.org/web/20260723164258/https://openaipublic.blob.core.windows.net/encodings/cl100k_base.tiktoken";
+        hash = "sha256-Ijkht27pm96ZW3/3OFE+7xAPtR0YyTWXoRO8/+hlsqc=";
+      };
+    }
+  ];
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "paperless-ngx";
+  version = "3.0.4";
   pyproject = true;
 
-  version = "2.20.15";
-
   src = fetchFromGitHub {
     owner = "paperless-ngx";
     repo = "paperless-ngx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Czh4Knel0IIHsTc3kEnp1153Kv+3721GRCbTYTkeCDg=";
+    hash = "sha256-3gQtrafqr0avRkFCIlvu7apk2NUNVOFxkdhFEUSCz9I=";
   };
 
-  patches = [
-    # fix tests with latest filelock
-    (fetchpatch {
-      url = "https://github.com/paperless-ngx/paperless-ngx/commit/5e1202a4168fbc8e36f816f36eb16dd7636e9d9c.diff";
-      includes = [ "src/*" ];
-      hash = "sha256-ZDC+T4DyOBBV8SCw8xyeYGua1XOhiP7eoZthnSE/Fkk=";
-    })
-  ];
-
   postPatch = ''
-    # pytest-xdist with to many threads makes the tests flaky
-    if (( $NIX_BUILD_CORES > 3)); then
-      NIX_BUILD_CORES=3
-    fi
     substituteInPlace pyproject.toml \
       --replace-fail '"--numprocesses=auto",' "" \
       --replace-fail '--maxprocesses=16' "--numprocesses=$NIX_BUILD_CORES"
@@ -109,21 +95,12 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
-    "bleach"
-    "celery"
     "django-allauth"
-    "django-auditlog"
-    "django-cachalot"
     "django-filter"
-    "django-guardian"
     "drf-spectacular-sidecar"
-    "python-dotenv"
-    "gotenberg-client"
-    "nltk"
     "redis"
-    "scikit-learn"
-    "tika-client"
-    "tqdm"
+    "torch"
+    "zxing-cpp"
     # requested by maintainer
     "imap-tools"
     "ocrmypdf"
@@ -133,8 +110,10 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   dependencies =
     with pythonPackages;
     [
+      azure-ai-documentintelligence
       babel
       bleach
+      celery
       channels
       channels-redis
       concurrent-log-handler
@@ -143,13 +122,13 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       django-allauth
       django-auditlog
       django-cachalot
-      django-celery-results
       django-compression-middleware
       django-cors-headers
       django-extensions
       django-filter
       django-guardian
       django-multiselectfield
+      django-rich
       django-soft-delete
       django-treenode
       djangorestframework
@@ -162,13 +141,20 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       gotenberg-client
       granian
       httpx-oauth
+      ijson
       imap-tools
-      inotifyrecursive
       jinja2
       langdetect
+      llama-index-core
+      llama-index-embeddings-huggingface
+      llama-index-embeddings-ollama
+      llama-index-embeddings-openai-like
+      llama-index-llms-ollama
+      llama-index-llms-openai-like
       mysqlclient
       nltk
       ocrmypdf
+      openai
       pathvalidate
       pdf2image
       psycopg
@@ -178,16 +164,18 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       python-gnupg
       python-ipware
       python-magic
-      pyzbar
       rapidfuzz
       redis
+      regex
       scikit-learn
+      sentence-transformers
       setproctitle
+      sqlite-vec
+      tantivy
       tika-client
-      tqdm
-      watchdog
+      torch
+      watchfiles
       whitenoise
-      whoosh-reloaded
       zxing-cpp
     ]
     ++ django-allauth.optional-dependencies.mfa
@@ -195,6 +183,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     ++ redis.optional-dependencies.hiredis;
 
   postBuild = ''
+    # v3 rejects the default secret key at import, which the manage.py calls below hit.
+    export PAPERLESS_SECRET_KEY=super-safe-secret-key
+
     # Compile manually because `pythonRecompileBytecodeHook` only works
     # for files in `python.sitePackages`
     ${pythonPackages.python.pythonOnBuildForHost.interpreter} -OO -m compileall src
@@ -235,6 +226,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   nativeCheckInputs = with pythonPackages; [
     daphne
     factory-boy
+    faker
     imagehash
     pytest-cov-stub
     pytest-django
@@ -244,6 +236,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     pytest-rerunfailures
     pytest-xdist
     pytestCheckHook
+    time-machine
   ];
 
   # manually managed in postPatch
@@ -269,6 +262,11 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
     # the generated pyc files conflict when running the tests
     rm -r build/lib
+  ''
+  # Use the seeded tiktoken cache so the paperless_ai tests tokenize offline, see above.
+  # Gated to avoid the download on runs with tests disabled.
+  + lib.optionalString finalAttrs.doInstallCheck ''
+    export TIKTOKEN_CACHE_DIR=${tiktokenCacheDir}
   '';
 
   disabledTests = [
@@ -301,6 +299,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       nltkDataDir
       path
       tesseract5
+      tiktokenCacheDir
       ;
     inherit (pythonPackages) python;
     tests = { inherit (nixosTests) paperless; };
