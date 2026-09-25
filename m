From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 07:53:32 +0000
Message-ID: <566754.patch.8f6784c045a8@nixpkgs.nixlore.dev>
In-Reply-To: <566754@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754/commits/8f6784c045a82dd78231fbe95f9114857ecf0e20
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grist-core/0001-nixos.patch   |  88 +++++++
 .../gr/grist-core/fetch-grist-enterprise.nix  |  54 ++++
 pkgs/by-name/gr/grist-core/package.nix        | 244 ++++++++++++++++++
 3 files changed, 386 insertions(+)
 create mode 100644 pkgs/by-name/gr/grist-core/0001-nixos.patch
 create mode 100644 pkgs/by-name/gr/grist-core/fetch-grist-enterprise.nix
 create mode 100644 pkgs/by-name/gr/grist-core/package.nix

diff --git a/pkgs/by-name/gr/grist-core/0001-nixos.patch b/pkgs/by-name/gr/grist-core/0001-nixos.patch
new file mode 100644
index 000000000000..4e75bbd44d80
--- /dev/null
+++ b/pkgs/by-name/gr/grist-core/0001-nixos.patch
@@ -0,0 +1,88 @@
+diff --git a/sandbox/gvisor/run.py b/sandbox/gvisor/run.py
+index db074508..d94b3cc8 100755
+--- a/sandbox/gvisor/run.py
++++ b/sandbox/gvisor/run.py
+@@ -75,8 +75,8 @@ mounts = [             # These will be filled in more fully programmatically bel
+ binds = []
+ preserved = set()
+ env = [
+-  "PATH=/usr/local/bin:/usr/bin:/bin",
+-  "LD_LIBRARY_PATH=/usr/local/lib"      # Assumes python version in /usr/local
++  "PATH=@sandboxPath@",
++  "LD_LIBRARY_PATH=@sandboxLibPath@",
+ ] + (args.env or [])
+ settings = {
+   "ociVersion": "1.0.0",
+@@ -157,17 +157,13 @@ def preserve(*locations, short_failure=False):
+     })
+     preserved.add(location)
+ 
++
+ # Prepare the file system - blank out everything that need not be shared.
+-exceptions = ["/lib", "/lib64"]   # to be shared (read-only)
+-exceptions += ["/proc", "/sys"]   # already virtualized
++exceptions = ["/proc", "/sys"]  # already virtualized
+ 
+ # retain /bin and /usr/bin for utilities
+ start = args.start
+-if include_bash or start:
+-  exceptions.append("/bin")
+ 
+-preserve("/usr/bin")
+-preserve("/usr/local/lib")
+ 
+ # Support user-specific extra directories. This is handy if Python is
+ # somewhere weird and there is a maze of soft links to get
+@@ -176,31 +172,7 @@ extra_dirs = os.environ.get('GVISOR_EXTRA_DIRS')
+ if extra_dirs:
+   preserve(*extra_dirs.split(':'))
+ 
+-# Do not attempt to include symlink directories, they are not supported
+-# and will cause obscure failures. On debian bookworm /lib64 is a
+-# symlink and we do not appear to need it, relative to debian buster
+-# where it is a real directory.
+-if os.path.exists('/lib64') and not os.path.islink('/lib64'):
+-  preserve("/lib64")
+-if os.path.exists('/usr/lib64'):
+-  preserve("/usr/lib64")
+-preserve("/usr/lib")
+-
+-# include python3 for bash and python3
+-best_python_executable = None
+-# We expect python3 in /usr/bin or /usr/local/bin.
+-candidates = [
+-  path
+-  # Pick the most generic python if not matching python3.11.
+-  # Sorry this is delicate because of restores, mounts, symlinks.
+-  for pattern in ['python3.11', 'python3.10', 'python3.9', 'python3', 'python3*']
+-  for root in ['/usr/local', '/usr']
+-  for path in glob.glob(f'{root}/bin/{pattern}')
+-  if os.path.exists(path)
+-]
+-if not candidates:
+-  raise Exception('could not find python3')
+-best_python_executable = os.path.realpath(candidates[0])
++preserve("/nix/store")
+ 
+ # Set up any specific shares requested.
+ if args.mount:
+@@ -227,18 +199,15 @@ settings['mounts'] = sorted(tmpfs_mounts, key=lambda mount: mount["destination"]
+ # because gvisor is written in Go and doesn't use the standard library that faketime
+ # tweaks.
+ if args.faketime:
+-  preserve('/usr/lib/x86_64-linux-gnu/faketime')
+   cmd_args.append('faketime')
+   cmd_args.append('-f')
+   cmd_args.append('2020-01-01 00:00:00' if args.faketime == 'default' else args.faketime)
+-  preserve('/usr/bin/faketime')
+-  preserve('/bin/date')
+ 
+ # Pick and set an initial entry point (bash or python).
+ if start:
+   cmd_args.append(start)
+ else:
+-  cmd_args.append('bash' if include_bash else best_python_executable)
++  cmd_args.append('bash' if include_bash else "python3")
+ 
+ # Add any requested arguments for the program that will be run.
+ cmd_args += more_args
diff --git a/pkgs/by-name/gr/grist-core/fetch-grist-enterprise.nix b/pkgs/by-name/gr/grist-core/fetch-grist-enterprise.nix
new file mode 100644
index 000000000000..a6c481d8bdad
--- /dev/null
+++ b/pkgs/by-name/gr/grist-core/fetch-grist-enterprise.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  cacert,
+  curl,
+
+  fetchYarnDeps,
+}:
+{
+  gristSrc,
+  version,
+  hash,
+  offlineCacheHash,
+}:
+rec {
+  src = stdenv.mkDerivation (finalAttrs: {
+    pname = "grist-enterprise-src";
+    inherit version;
+
+    src = gristSrc;
+
+    phases = [
+      "buildPhase"
+      "installPhase"
+    ];
+
+    nativeBuildInputs = [
+      curl
+      cacert
+    ];
+
+    buildPhase = ''
+      ref=$(cat $src/buildtools/.grist-ee-version)
+
+      echo "Found grist-ee version: $ref"
+
+      curl "https://grist-static.com/ext/ext-built-''${ref}.tar.gz" -o ./tarball.tar.gz
+
+    '';
+    installPhase = ''
+      mkdir -p $out
+
+      tar -xvf ./tarball.tar.gz -C $out
+    '';
+
+    outputHash = hash;
+    outputHashAlgo = if finalAttrs.outputHash == "" then "sha256" else null;
+    outputHashMode = "recursive";
+  });
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${src}/ext/yarn.lock";
+    hash = offlineCacheHash;
+  };
+}
diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
new file mode 100644
index 000000000000..39f55b567324
--- /dev/null
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -0,0 +1,244 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+
+  fetchFromGitHub,
+  fetchYarnDeps,
+  writeScriptBin,
+
+  python3,
+  yarn,
+  nodejs,
+  node-gyp-build,
+  node-gyp,
+  node-pre-gyp,
+  fixup-yarn-lock,
+
+  yarnConfigHook,
+
+  sandboxEnv ? [ ],
+  extraPythonPackages ? p: [ ],
+
+  nixosTests,
+
+  enterpriseEdition ? false,
+
+  nix-update-script,
+}:
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    fetchGristEnterprise = callPackage ./fetch-grist-enterprise.nix { };
+
+    enterprise = fetchGristEnterprise {
+      gristSrc = finalAttrs.src;
+      inherit (finalAttrs) version;
+      hash = "sha256-7lqt+L/Qmx/3kl2zJnRsbmCSmu+iAyzpNnqI/yJD9Q8=";
+      offlineCacheHash = "sha256-oMLNZZolY9Wg4DwJyYPDL6K28aEyWcXS9ivnzCuYcS0=";
+    };
+
+    pythonEnv = python3.withPackages (
+      p:
+      extraPythonPackages p
+      ++ [
+        p.astroid
+        p.asttokens
+        p.chardet
+        p.et-xmlfile
+        p.executing
+        p.friendly-traceback
+        p.iso8601
+        p.lazy-object-proxy
+        p.openpyxl
+        p.phonenumbers
+        p.pure-eval
+        p.python-dateutil
+        p.roman
+        p.six
+        p.sortedcontainers
+        p.stack-data
+        p.typing-extensions
+        p.unittest-xml-reporting
+        p.wrapt
+      ]
+    );
+  in
+  {
+    pname = "grist-core";
+    version = "1.7.19";
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "gristlabs";
+      repo = "grist-core";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-IKnSluSQnPHO+qAwWF7KR/ukIDHVVulmJqIqaMI88Lg=";
+    };
+
+    offlineCache = fetchYarnDeps {
+      yarnLock = "${finalAttrs.src}/yarn.lock";
+      hash = "sha256-E8LDY7GF9d7+iXxr4BLYRUkwQxcpVihMU6HrXJ80pic=";
+    };
+
+    env = {
+      # We have our own way to fetch enterprise code because of nix
+      GRIST_SKIP_EXT_AUTOSETUP = "1";
+
+      sandboxPath = lib.makeSearchPath "bin" ([ pythonEnv ] ++ sandboxEnv);
+      sandboxLibPath = lib.makeLibraryPath ([ pythonEnv ] ++ sandboxEnv);
+    };
+
+    strictDeps = true;
+
+    patches = [
+      # Currently, gVisor sandboxing assumes the system is following the FHS.
+      # We thus adapt the sandboxing for nixos by removing all useless mounts
+      # and adding a readonly /nix/store. In particular this implies that all
+      # grist users will be able to browse the nix-store.
+      #
+      # See https://github.com/gristlabs/grist-core/issues/2022 for more details
+      ./0001-nixos.patch
+    ];
+
+    nativeBuildInputs = [
+      yarn
+      nodejs
+      fixup-yarn-lock
+      node-gyp-build
+      node-gyp
+      node-pre-gyp
+
+      yarnConfigHook
+
+      # napi-postinstall is only used for linting dependencies and/or useless checks
+      (writeScriptBin "napi-postinstall" ''
+        #!/bin/sh
+        # noop
+        echo "$@"
+      '')
+
+      pythonEnv
+    ];
+
+    buildInputs = [ pythonEnv ];
+
+    yarnInstallFlags = [
+      "--frozen-lockfile"
+      "--force"
+      "--ignore-engines"
+      "--ignore-platform"
+      # "--ignore-scripts"
+      "--no-progress"
+      "--non-interactive"
+      "--offline"
+    ];
+
+    postPatch = ''
+      rm .yarnrc
+    '';
+
+    preConfigure = ''
+      export HOME=$(mktemp -d)
+      export npm_config_nodedir=${nodejs}
+
+      # This one is needed during install process:
+      patchShebangs buildtools/install_edition.sh
+    '';
+
+    preBuild = ''
+      patchShebangs buildtools
+    ''
+    + lib.optionalString enterpriseEdition ''
+
+      echo "Copying ext"
+      cp -r --preserve=timestamps --reflink=auto -- "${enterprise.src}/ext" ./ext
+      chmod -R u+w -- "./ext"
+
+      pushd ext
+
+      yarn config --offline set yarn-offline-mirror ${enterprise.offlineCache}
+      fixup-yarn-lock yarn.lock
+
+      yarn install $yarnInstallFlags \
+        --production=false
+
+      patchShebangs node_modules
+
+      popd
+
+      ./buildtools/dedupe-ext-types.sh
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+
+      yarn --offline run build:prod
+
+      runHook postBuild
+    '';
+
+    postBuild = ''
+      rm -r ./node_modules
+      yarn install $yarnInstallFlags \
+        --production=true
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/grist-core"
+
+      cp -r {_build,node_modules,sandbox,static,bower_components} "$out/grist-core"
+      ${lib.optionalString enterpriseEdition ''
+        mkdir -p "$out/grist-core/ext"
+        cp -r ext/assets "$out/grist-core/ext/"
+        cp -r ext/node_modules "$out/grist-core/ext/"
+      ''}
+
+      runHook postInstall
+    '';
+
+    postInstall = ''
+      unlink $out/grist-core/static/mocha.js
+      unlink $out/grist-core/static/sinon.js
+      unlink $out/grist-core/static/mocha.css
+
+      unlink $out/grist-core/node_modules/msgpackr/node_modules/.bin/download-msgpackr-prebuilds
+      unlink $out/grist-core/node_modules/.bin/download-msgpackr-prebuilds
+
+      unlink $out/grist-core/bower_components/bootstrap
+
+      substituteAllInPlace $out/grist-core/sandbox/gvisor/run.py
+    '';
+
+    passthru = {
+      inherit pythonEnv;
+      enterpriseSrc = enterprise.src;
+      enterpriseOfflineCache = enterprise.offlineCache;
+      tests.grist-core = nixosTests.grist-core;
+
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--custom-dep"
+          "enterpriseSrc"
+          "--custom-dep"
+          "enterpriseOfflineCache"
+        ];
+      };
+    };
+
+    meta = {
+      maintainers = with lib.maintainers; [
+        sinavir
+      ];
+      description = ''
+        Relational spreadsheet tool that sits between databases and
+        spreadsheets.
+      '';
+      homepage = "https://github.com/gristlabs/grist-core";
+      license = if enterpriseEdition then lib.unfree else lib.licenses.asl20;
+      platforms = lib.platforms.linux;
+    };
+  }
+)
