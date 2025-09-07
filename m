From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pgadmin4: move to by-name
Date: Sun, 07 Sep 2025 20:38:50 +0000
Message-ID: <441037.patch.62a639d55519@nixpkgs.nixlore.dev>
In-Reply-To: <441037@nixpkgs.nixlore.dev>
References: <441037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441037/commits/62a639d55519cae2a2f725d64dbdfbd97c7b52f4
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a85e9001f321f483be41ff55639582c4cb32a683)
---
 .../pg/pgadmin4/check-system-config-dir.patch |  15 +
 .../by-name/pg/pgadmin4/expose-setup.py.patch |  40 +++
 pkgs/by-name/pg/pgadmin4/missing-hashes.json  |  43 +++
 pkgs/by-name/pg/pgadmin4/package.nix          | 277 ++++++++++++++++++
 pkgs/by-name/pg/pgadmin4/update.sh            |  69 +++++
 .../pgadmin/check-system-config-dir.patch     |  15 -
 pkgs/tools/admin/pgadmin/default.nix          | 277 ------------------
 .../tools/admin/pgadmin/expose-setup.py.patch |  40 ---
 pkgs/tools/admin/pgadmin/missing-hashes.json  |  43 ---
 pkgs/tools/admin/pgadmin/update.sh            |  69 -----
 pkgs/top-level/all-packages.nix               |   4 +-
 11 files changed, 445 insertions(+), 447 deletions(-)
 create mode 100644 pkgs/by-name/pg/pgadmin4/check-system-config-dir.patch
 create mode 100644 pkgs/by-name/pg/pgadmin4/expose-setup.py.patch
 create mode 100644 pkgs/by-name/pg/pgadmin4/missing-hashes.json
 create mode 100644 pkgs/by-name/pg/pgadmin4/package.nix
 create mode 100755 pkgs/by-name/pg/pgadmin4/update.sh
 delete mode 100644 pkgs/tools/admin/pgadmin/check-system-config-dir.patch
 delete mode 100644 pkgs/tools/admin/pgadmin/default.nix
 delete mode 100644 pkgs/tools/admin/pgadmin/expose-setup.py.patch
 delete mode 100644 pkgs/tools/admin/pgadmin/missing-hashes.json
 delete mode 100755 pkgs/tools/admin/pgadmin/update.sh

diff --git a/pkgs/by-name/pg/pgadmin4/check-system-config-dir.patch b/pkgs/by-name/pg/pgadmin4/check-system-config-dir.patch
new file mode 100644
index 000000000000..ce1778f32599
--- /dev/null
+++ b/pkgs/by-name/pg/pgadmin4/check-system-config-dir.patch
@@ -0,0 +1,15 @@
+--- a/web/pgadmin/evaluate_config.py      2023-04-11 17:36:46.000000000 +0200
++++ b/web/pgadmin/evaluate_config.py    2023-04-14 09:54:33.496434314 +0200
+@@ -76,6 +76,12 @@
+         custom_config_settings.update(config_system_settings)
+     except ImportError:
+         pass
++    except PermissionError:
++        print(f"Permission denied to open {str(system_config_dir + '/config_system.py')}. \n \
++              If you are running pgadmin4-desktopmode please make sure you disable  \n \
++              the pgadmin NixOS module first. If you rely on settings in \n \
++              {str(system_config_dir + '/config_system.py')}, please check the correct permissions.")
++        pass
+
+
+ def evaluate_and_patch_config(config: dict) -> dict:
diff --git a/pkgs/by-name/pg/pgadmin4/expose-setup.py.patch b/pkgs/by-name/pg/pgadmin4/expose-setup.py.patch
new file mode 100644
index 000000000000..67e588c5be83
--- /dev/null
+++ b/pkgs/by-name/pg/pgadmin4/expose-setup.py.patch
@@ -0,0 +1,40 @@
+diff --git a/pkg/pip/setup_pip.py b/pkg/pip/setup_pip.py
+index c65795b10..e56b6a6f3 100644
+--- a/pkg/pip/setup_pip.py
++++ b/pkg/pip/setup_pip.py
+@@ -101,7 +101,7 @@ setup(
+
+     entry_points={
+         'console_scripts': ['pgadmin4=pgadmin4.pgAdmin4:main',
+-                            'pgadmin4-cli=pgadmin4.setup:main'],
++                            'pgadmin4-cli=pgadmin4.setup:app'],
+     },
+
+ )
+diff --git a/web/pgadmin/model/__init__.py b/web/pgadmin/model/__init__.py
+index 4c36dd1..a492365 100644
+--- a/web/pgadmin/model/__init__.py
++++ b/web/pgadmin/model/__init__.py
+@@ -23,7 +23,6 @@ from flask_sqlalchemy import SQLAlchemy
+ from sqlalchemy.ext.mutable import MutableDict
+ import sqlalchemy.types as types
+ import uuid
+-import config
+
+ ##########################################################################
+ #
+@@ -41,10 +40,12 @@ SCHEMA_VERSION = 35
+ #
+ ##########################################################################
+
++# hardcode poolsize and max_overflow due to a circular import (config imports model,
++# model now tries to import config)
+ db = SQLAlchemy(
+     engine_options={
+-        'pool_size': config.CONFIG_DATABASE_CONNECTION_POOL_SIZE,
+-        'max_overflow': config.CONFIG_DATABASE_CONNECTION_MAX_OVERFLOW})
++        'pool_size': 5,
++        'max_overflow': 100})
+
+
+ USER_ID = 'user.id'
diff --git a/pkgs/by-name/pg/pgadmin4/missing-hashes.json b/pkgs/by-name/pg/pgadmin4/missing-hashes.json
new file mode 100644
index 000000000000..05460a63f4a7
--- /dev/null
+++ b/pkgs/by-name/pg/pgadmin4/missing-hashes.json
@@ -0,0 +1,43 @@
+{
+  "@img/sharp-darwin-arm64@npm:0.34.3": "c5ed848f3cecaced50be6d1805cfb23586299f119a9917880c3f590b7ddd54b930e493c73480d13452503101168f92a0dc85ccc5b19b330470a5fe69e1fcf206",
+  "@img/sharp-darwin-x64@npm:0.34.3": "7e892ca052c8eb9002fb6e86e0a7893aff909e0f203f6ada7a67f4ca7e189631203189700a498ab3401280f5c042f5b08c3f7bc713192a97228864e9c4527743",
+  "@img/sharp-libvips-darwin-arm64@npm:1.2.0": "35d0d475da11fdfd7f5b5f7f1de4376ac04de6d6e0879833f71b2fa305b9d58c96ee464cf234060506ef9b1e2eabe5c09c302e818f8899b2ced1fcb7f85c01eb",
+  "@img/sharp-libvips-darwin-x64@npm:1.2.0": "e853f3b8a19d815af553b703e1d6d70abec525c61f3f19cc8a9d50d3749bc563b7f255307709b7c0836f76b110948489d3a9a3932d2fbc1775a083a56979bf56",
+  "@img/sharp-libvips-linux-arm64@npm:1.2.0": "ec53e3e62c9351e28ea0e4c26a1d8ab257ac003e8184b1757b79c2a240baecec2452e0dbca08c8227fd01c498801c428230261fdb86198e873e07347d741c3c7",
+  "@img/sharp-libvips-linux-arm@npm:1.2.0": "a2f9822cb2ac5b315f2a02c59ebdb235f6c45251207795f83f1a92db696a9deced882dc752bdddd1eab98da5d7d1d1e9968ae142313ff09960b7ae30b760ba07",
+  "@img/sharp-libvips-linux-ppc64@npm:1.2.0": "e90e1c46e6020f3a96562dd526549af2fabff46a1576f2e7af003be4b5efeb6fc8caa8e303e2eeb58129c938be31e0bf067736072479f2298152230cecd5fce4",
+  "@img/sharp-libvips-linux-s390x@npm:1.2.0": "2cf62c8b285effd3a3ec8854bc5fd78af162459294a6d9847af33d6bdeacfbad81cb0bec68b76889b148306a8a28492b4d44e6c96b778d0879349180191d758d",
+  "@img/sharp-libvips-linux-x64@npm:1.2.0": "ca342d07d1f0d22559f26bdcc0354f87a845ef19c69c22e37d9e23d71de15159f50d01183e8e7ea75e0ccfb6c7be9406741414a1f3534ec4aba10e51f0d7dffd",
+  "@img/sharp-libvips-linuxmusl-arm64@npm:1.2.0": "aa248f0c8602b0a17fdb5c1b00ce7dbb09f05b94a45ee7f226eaebfa459d4ee3fd407c62244902e15699927943c511a7fe045b575185ecc9b585987b64ae6cb1",
+  "@img/sharp-libvips-linuxmusl-x64@npm:1.2.0": "811071647c5129a1ead1e54b8f4672061bbbc1177d1d49127c755848e81f21bcbf5bf438c0e53118e731be5e000235904de3b5cf305053de015b56609a059371",
+  "@img/sharp-linux-arm64@npm:0.34.3": "3e8d53f54789b3d98dc14bf696917ff50f8c8c355aedc0dc90890ca764259bafec7390eabe262ce843eab8b74e0c128858128ce614e0b85dcba28d6b9ce3ea3f",
+  "@img/sharp-linux-arm@npm:0.34.3": "563c48ee129e5f3c6afed71ffba9c79a4369e7967e7b3a4a97d9b1e5aefa511873d3cd7a568ec42cd5968ea76f89ab93ee65c1363170af50559b620bfdb89d5b",
+  "@img/sharp-linux-ppc64@npm:0.34.3": "5973f8c522f33f826efff4052e253ec554882db54421a00f2636594e9ccc27e16dfb865f8de101678cb07b1a2d31b516ce4a88b65132ecc1101d07b6cc1bd571",
+  "@img/sharp-linux-s390x@npm:0.34.3": "284d2fcd9cc297b27ec135b0c63d5a6170cb17be378d92c75ec19b6034e7ed5801cab04ca17d445a80b073d67c4f9fe809334f5d4edf533c2d81d66d5d882ef3",
+  "@img/sharp-linux-x64@npm:0.34.3": "a370c04ca6d4145e6d6529d84b133d80e88d408e4483ba168e5993e5b4c0cbd2db57d4e53aca0bfa43320b571ff8bd70c22d8d7f5fadb5e5df1ded91393ae71d",
+  "@img/sharp-linuxmusl-arm64@npm:0.34.3": "c63d8afda1a7d4810bdc19473b6235313d923f8763a8dfc182465b63b8e4805769a9e92a8b2136f0235e07ae1b1ab63adfa904bb833d64f0495108dfc180a475",
+  "@img/sharp-linuxmusl-x64@npm:0.34.3": "9500e8f5d0ab96395a8d522920f25d4376d928ec58e88b3a5dbce5249c26efec046d20845bee8e9233fbff5287cfa979cfc079bc608342d257a6827be6cc0322",
+  "@img/sharp-wasm32@npm:0.34.3": "840dd97d3151b2189c3d0ee0746c139cbdd0441d5d5dfc87d2dd9970fc2c5448a3815c3110c64009998d165ca6dc7b5d58811b98b2c1e4ab0a1eb5ad97275f1e",
+  "@img/sharp-win32-arm64@npm:0.34.3": "adc7d18a8334ca1fea09c877dc9493e75a9018f73dc63038c8ccef7535a272c0aa3c2a9867a49a223703747149fb1fe57ef8580dd6098f0f33c602a876a48e1b",
+  "@img/sharp-win32-ia32@npm:0.34.3": "eef220adf1240429f72d9a9aadc22ccb741889785fa025396cfed41603364990b5f3841cee4d60525b22e65f36c7416297581300c873268fe2b7bb67087ada73",
+  "@img/sharp-win32-x64@npm:0.34.3": "5a5d2624bea7a31393b5a89738ad22a2b020a67f5e5b9eb40063510b514e8516b0fb4e320ff9eb1d32fa2ee3b4c3a0387333d051da28d93957116cbbd63b5fe0",
+  "@unrs/resolver-binding-android-arm-eabi@npm:1.11.0": "c1b6a9231008b88b21ae121b947704c933bed766f429ee30e464ce8602793ad8420dee1107e5a389d358b9fb9130c1c04a45c54fd23f76fffc148322f77aac21",
+  "@unrs/resolver-binding-android-arm64@npm:1.11.0": "30870e5ceee3dd1be8150d1c7d719bd459ebdc1c7134e0fdf1f0864f15d395d490966373895728dc05a56ea19acce6a210826acce7fb4ae2806805b04204498b",
+  "@unrs/resolver-binding-darwin-arm64@npm:1.11.0": "050dee0e5fdbcb4104dba8ecdff32a37abc349406fd3f20f7aa5b90eff446db7791a948c9d508d0f801c21d697d88082d974ebd7eb034257bacfd1b91c9e52fa",
+  "@unrs/resolver-binding-darwin-x64@npm:1.11.0": "c88bd64753d75539d66fb149f190edafb6415cf178619b27d778b98f6aeb1c538730842f522b7ce0b209ed07c73644d729c55883b3d854317c8395c1e36325e9",
+  "@unrs/resolver-binding-freebsd-x64@npm:1.11.0": "f0da5e7d2ddc0c6af523741dc0395340c7cd908510c342a0e8a20e2281fdc7e9b965339d1a337cf358883a3e41b393e26315950c9ab3594c342a758065e83f01",
+  "@unrs/resolver-binding-linux-arm-gnueabihf@npm:1.11.0": "e3379d1e50209ea97066f7e275285fa9fdafe51e0b55786283cf72f6fde0d7b2bcbadf5443f8fe4d4852033ee9737ea4965b768660fb8fe5424f8df383eb1e63",
+  "@unrs/resolver-binding-linux-arm-musleabihf@npm:1.11.0": "af37c332162f948867da2ce5c0cf2482447d3458437116f90e9a7bdbfb69ff7ce64151c5aacd6b82ad0d0b49bbca13cca098bc448fe736e7b2451d3def580dcc",
+  "@unrs/resolver-binding-linux-arm64-gnu@npm:1.11.0": "9b0b1649b6493af4383e92453699f970acce726e69f666ba9f23ee7cd43393bce56ed18aa1d7d54550e17e46cd814eb2fd5a78fab64b2794b2647bc6f081f38a",
+  "@unrs/resolver-binding-linux-arm64-musl@npm:1.11.0": "defe8b45c1700d577cc5d7b672bbde3b22b5e8ceaa9778742c7b6735665e9e778cc4223a230a8d6c8175ece6bbe896dfb4c142be9f4c9dac35bd8c131ae0bb23",
+  "@unrs/resolver-binding-linux-ppc64-gnu@npm:1.11.0": "14ef4060c46d15b656e8b9d76da3d52251e9b2ac9e72036d6563cea82912cfb3c1ec054772641427e2422d8701275692c8820be8870feea710de212ecb286c43",
+  "@unrs/resolver-binding-linux-riscv64-gnu@npm:1.11.0": "b781e07bbdf954976f057242b5b450c85866b6cafbad316dfde45f7ef323b55ce85127cd1275e180efa091046347edb1486b7e551eb3f0f2ff462668998e426b",
+  "@unrs/resolver-binding-linux-riscv64-musl@npm:1.11.0": "be1be1eee6f46549473392ed8f0625127e1cad3aa5bc4979d9e1d9bbb99274b78451aab2318b3e2573be1096f845a3d4014de1888f6055b0135596bc8a475311",
+  "@unrs/resolver-binding-linux-s390x-gnu@npm:1.11.0": "1ec2f875f3548dc1646ab6a2a5d3143872b15797ac11842aff61f01c90c7239752fe2e634ce8da6f8908630a8132a0e0e0c3cff45719802fec464d53fcb1e64d",
+  "@unrs/resolver-binding-linux-x64-gnu@npm:1.11.0": "1257c1d3d37a1b47d0b50f68ebe6401f5f38f2a95635e475178a159c95c9a8c78fe6455bb93ff2dfc7885174e15b4df8d3fcba3f1dfa6a65662d9ec92eb7c34d",
+  "@unrs/resolver-binding-linux-x64-musl@npm:1.11.0": "af64c0803ac865d8726c45ed9208110d8720df441ed5da6b0a9667ecb963c7cd3e3ee5bccc7a97e73793e30dd7421e468560428e73469ad1513ed4c76441ee3d",
+  "@unrs/resolver-binding-wasm32-wasi@npm:1.11.0": "7172db7c1cd756c95ba7ba6f49526ac7be03960cd7928ec9fd5c757001d28fa2bf652a31671ac3b131bb37e627bd4b6f592023a9f5b6b820f33ad93cc6b88acf",
+  "@unrs/resolver-binding-win32-arm64-msvc@npm:1.11.0": "a0ffc06551498f263547a3371252f2ff8ce38da28f726ae8d6c4e1be8e968596e0b3fad8fadcc01856bde845733a8527d4b55727b9fbd1774da5728423a76181",
+  "@unrs/resolver-binding-win32-ia32-msvc@npm:1.11.0": "64478bb41d415cd2ac220b3518e286e24bbb18f50083545d1d8a40b565caaa24d72f43fb79c57f1ca919591870e27289ddf3c69cb5b763fd686c354fdd1e6e1b",
+  "@unrs/resolver-binding-win32-x64-msvc@npm:1.11.0": "9b44241725f19ba4aeb9377f7be3153b3e36971f9224b502921cffb72122ed9fa9f7b0a77e3bd6ec941c18f8b161782b4e8ea43eafc61e9d575d40c4c88c367b"
+}
diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
new file mode 100644
index 000000000000..894d1e0061d3
--- /dev/null
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -0,0 +1,277 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  zlib,
+  nixosTests,
+  postgresqlTestHook,
+  postgresql,
+  yarn-berry_4,
+  nodejs,
+  autoconf,
+  automake,
+  libtool,
+  libpng,
+  nasm,
+  pkg-config,
+  stdenv,
+  server-mode ? true,
+}:
+
+let
+  pname = "pgadmin";
+  version = "9.6";
+  yarnHash = "sha256-G3iG11nPEtco7FJe1H4s85tMpHqmUgPbj68gADBqDfY=";
+
+  src = fetchFromGitHub {
+    owner = "pgadmin-org";
+    repo = "pgadmin4";
+    rev = "REL-${lib.versions.major version}_${lib.versions.minor version}";
+    hash = "sha256-9WYyfioDb2eDf4oeMQ0kF/NUOuwki5gVZjlmels/+1g=";
+  };
+
+  # keep the scope, as it is used throughout the derivation and tests
+  # this also makes potential future overrides easier
+  pythonPackages = python3.pkgs.overrideScope (final: prev: { });
+
+  # don't bother to test kerberos authentication
+  # skip tests on macOS which fail due to an error in keyring, see https://github.com/NixOS/nixpkgs/issues/281214
+  skippedTests = builtins.concatStringsSep "," (
+    [ "browser.tests.test_kerberos_with_mocking" ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "browser.server_groups.servers.tests.test_all_server_get"
+      "browser.server_groups.servers.tests.test_check_connect"
+      "browser.server_groups.servers.tests.test_check_ssh_mock_connect"
+      "browser.server_groups.servers.tests.test_is_password_saved"
+    ]
+  );
+in
+
+pythonPackages.buildPythonApplication rec {
+  inherit pname version src;
+  missingHashes = ./missing-hashes.json;
+
+  offlineCache = yarn-berry_4.fetchYarnBerryDeps {
+    inherit missingHashes;
+    src = src + "/web";
+    hash = yarnHash;
+  };
+
+  # from Dockerfile
+  CPPFLAGS = "-DPNG_ARM_NEON_OPT=0";
+
+  format = "setuptools";
+
+  patches = [
+    # Expose setup.py for later use
+    ./expose-setup.py.patch
+    # check for permission of /etc/pgadmin/config_system and don't fail
+    ./check-system-config-dir.patch
+  ];
+
+  postPatch = ''
+    # patching Makefile, so it doesn't try to build sphinx documentation here
+    # (will do so later)
+    substituteInPlace Makefile \
+      --replace-fail 'LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 $(MAKE) -C docs/en_US -f Makefile.sphinx html' "true"
+
+    # fix document which refers a non-existing document and fails
+    substituteInPlace docs/en_US/contributions.rst \
+      --replace-fail "code_snippets" ""
+    # relax dependencies
+    sed 's|==|>=|g' -i requirements.txt
+    # fix extra_require error with "*" in match
+    sed 's|*|0|g' -i requirements.txt
+    substituteInPlace pkg/pip/setup_pip.py \
+      --replace-fail "req = req.replace('psycopg[c]', 'psycopg[binary]')" "req = req"
+    ${lib.optionalString (!server-mode) ''
+      substituteInPlace web/config.py \
+        --replace-fail "SERVER_MODE = True" "SERVER_MODE = False"
+    ''}
+  '';
+
+  dontYarnBerryInstallDeps = true;
+  preBuild = ''
+    # Adapted from pkg/pip/build.sh
+    echo Creating required directories...
+    mkdir -p pip-build/pgadmin4/docs
+
+    echo Building the documentation
+    cd docs/en_US
+    sphinx-build -W -b html -d _build/doctrees . _build/html
+
+    # Build the clean tree
+    cd ..
+    cp -r * ../pip-build/pgadmin4/docs
+    for DIR in `ls -d ??_??/`
+    do
+      if [ -d ''${DIR}_build/html ]; then
+          mkdir -p ../pip-build/pgadmin4/docs/''${DIR}_build
+          cp -R ''${DIR}_build/html ../pip-build/pgadmin4/docs/''${DIR}_build
+      fi
+    done
+    cd ../
+
+    echo Building the web frontend...
+    cd web
+    (
+    export LD=$CC # https://github.com/imagemin/optipng-bin/issues/108
+    yarnBerryConfigHook
+    )
+    yarn webpacker
+    cp -r * ../pip-build/pgadmin4
+    # save some disk space
+    rm -rf ../pip-build/pgadmin4/node_modules
+
+    cd ..
+
+    echo Creating distro config...
+    echo HELP_PATH = \'../../docs/en_US/_build/html/\' > pip-build/pgadmin4/config_distro.py
+    echo MINIFY_HTML = False >> pip-build/pgadmin4/config_distro.py
+
+    echo Creating manifest...
+    echo recursive-include pgadmin4 \* > pip-build/MANIFEST.in
+
+    echo Building wheel...
+    cd pip-build
+    # copy non-standard setup.py to local directory
+    # so setuptools-build-hook can call it
+    cp -v ../pkg/pip/setup_pip.py setup.py
+  '';
+
+  nativeBuildInputs = with pythonPackages; [
+    cython
+    pip
+    sphinx
+    yarn-berry_4
+    yarn-berry_4.yarnBerryConfigHook
+    nodejs
+  ];
+
+  buildInputs = [
+    zlib
+    pythonPackages.wheel
+  ];
+
+  propagatedBuildInputs = with pythonPackages; [
+    flask
+    flask-login
+    flask-mail
+    flask-migrate
+    flask-sqlalchemy
+    flask-wtf
+    flask-compress
+    passlib
+    pytz
+    simplejson
+    sqlparse
+    wtforms
+    flask-paranoid
+    psutil
+    psycopg
+    python-dateutil
+    sqlalchemy
+    itsdangerous
+    flask-security
+    bcrypt
+    cryptography
+    sshtunnel
+    ldap3
+    flask-babel
+    gssapi
+    flask-socketio
+    eventlet
+    user-agents
+    wheel
+    authlib
+    qrcode
+    pillow
+    pyotp
+    botocore
+    boto3
+    azure-mgmt-subscription
+    azure-mgmt-rdbms
+    azure-mgmt-resource
+    azure-identity
+    sphinxcontrib-youtube
+    dnspython
+    google-auth-oauthlib
+    google-api-python-client
+    keyring
+    typer
+    rich
+    jsonformatter
+    libgravatar
+    setuptools
+  ];
+
+  passthru.tests = {
+    inherit (nixosTests) pgadmin4;
+  };
+
+  nativeCheckInputs = [
+    postgresqlTestHook
+    postgresql
+    pythonPackages.testscenarios
+    pythonPackages.selenium
+  ];
+
+  # sandboxing issues on aarch64-darwin, see https://github.com/NixOS/nixpkgs/issues/198495
+  doCheck = !postgresqlTestHook.meta.broken;
+
+  checkPhase = ''
+    runHook preCheck
+
+    ## Setup ##
+
+    # pgadmin needs a home directory to save the configuration
+    export HOME=$TMPDIR
+    cd pgadmin4
+
+    # set configuration for postgresql test
+    # also ensure Server Mode is set to false. If not, the tests will fail, since pgadmin expects read/write permissions
+    # in /var/lib/pgadmin and /var/log/pgadmin
+    # see https://github.com/pgadmin-org/pgadmin4/blob/fd1c26408bbf154fa455a49ee5c12895933833a3/web/regression/runtests.py#L217-L226
+    cp -v regression/test_config.json.in regression/test_config.json
+    substituteInPlace regression/test_config.json --replace-fail "localhost" "$PGHOST"
+    substituteInPlace regression/runtests.py --replace-fail "builtins.SERVER_MODE = None" "builtins.SERVER_MODE = False"
+
+    ## Browser test ##
+    python regression/runtests.py --pkg browser --exclude ${skippedTests}
+
+    ## Reverse engineered SQL test ##
+    python regression/runtests.py --pkg resql
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Administration and development platform for PostgreSQL${
+      lib.optionalString (!server-mode) ". Desktop Mode"
+    }";
+    longDescription = ''
+      pgAdmin 4 is designed to meet the needs of both novice and experienced Postgres users alike,
+      providing a powerful graphical interface that simplifies the creation, maintenance and use of database objects.
+      ${
+        if server-mode then
+          ''
+            This version is build with SERVER_MODE set to True (the default). It will require access to `/var/lib/pgadmin`
+            and `/var/log/pgadmin`. This is the default version for the NixOS module `services.pgadmin`.
+            This should NOT be used in combination with the `pgadmin4-desktopmode` package as they will interfere.
+          ''
+        else
+          ''
+            This version is build with SERVER_MODE set to False. It will require access to `~/.pgadmin/`. This version is suitable
+            for single-user deployment or where access to `/var/lib/pgadmin` cannot be granted or the NixOS module cannot be used (e.g. on MacOS).
+            This should NOT be used in combination with the NixOS module `pgadmin` as they will interfere.
+          ''
+      }
+    '';
+    homepage = "https://www.pgadmin.org/";
+    license = lib.licenses.mit;
+    changelog = "https://www.pgadmin.org/docs/pgadmin4/latest/release_notes_${lib.versions.major version}_${lib.versions.minor version}.html";
+    maintainers = with lib.maintainers; [ gador ];
+    mainProgram = "pgadmin4";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/pg/pgadmin4/update.sh b/pkgs/by-name/pg/pgadmin4/update.sh
new file mode 100755
index 000000000000..de6bfcf81988
--- /dev/null
+++ b/pkgs/by-name/pg/pgadmin4/update.sh
@@ -0,0 +1,69 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl wget jq common-updater-scripts yarn-berry_4 yarn-berry_4.yarn-berry-fetcher
+
+set -eu -o pipefail
+
+TMPDIR=/tmp/pgadmin-update-script
+
+cleanup() {
+  if [ -e $TMPDIR/.done ]
+  then
+    rm -rf "$TMPDIR"
+  else
+    echo
+    read -p "Script exited prematurely. Do you want to delete the temporary directory $TMPDIR ? " -n 1 -r
+    echo
+    if [[ $REPLY =~ ^[Yy]$ ]]
+    then
+      rm -rf "$TMPDIR"
+    fi
+  fi
+}
+
+trap cleanup EXIT
+
+scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
+nixpkgs=$(realpath "$scriptDir"/../../../..)
+
+newest_version="$(curl -s https://www.pgadmin.org/versions.json | jq -r .pgadmin4.version)"
+old_version=$(nix-instantiate --eval -E "(import \"$nixpkgs\" { config = {}; overlays = []; }).pgadmin4.version" | tr -d '"')
+url="https://ftp.postgresql.org/pub/pgadmin/pgadmin4/v${newest_version}/source/pgadmin4-${newest_version}.tar.gz"
+
+if [[ $newest_version == $old_version ]]; then
+  printf "Already at latest version $newest_version\n"
+  exit 0
+fi
+printf "New version: $newest_version \n"
+
+# don't use mktemp, so if a network error happens, we can resume from there
+mkdir -p $TMPDIR
+pushd $TMPDIR
+wget -c $url
+tar -xzf "pgadmin4-$newest_version.tar.gz"
+cd "pgadmin4-$newest_version/web"
+
+printf "Will now generate the hash. This will download the packages to the nix store and also take some time\n"
+yarn-berry-fetcher missing-hashes yarn.lock > missing-hashes.json
+if [[ $(wc -l <missing-hashes.json) -ge 2 ]]; then
+  YARN_HASH=$(yarn-berry-fetcher prefetch yarn.lock missing-hashes.json)
+else
+  YARN_HASH=$(yarn-berry-fetcher prefetch yarn.lock)
+fi
+printf "Done\n"
+
+if [[ -f missing-hashes.json ]]; then
+  if [[ ! -f "$nixpkgs/pkgs/by-name/pg/pgadmin4/missing-hashes.json" ]]; then
+    printf "PLEASE NOTE: FIRST TIME OF FINDING MISSING HASHES!"
+    printf "Please add \"missingHashes = ./missing-hashes.json\" to pgadmin derivation"
+  fi
+  printf "Copy files to nixpkgs\n"
+  cp missing-hashes.json "$nixpkgs/pkgs/by-name/pg/pgadmin4"
+fi
+
+printf "Done\n"
+popd
+
+sed -i -E -e "s#yarnHash = \".*\"#yarnHash = \"$YARN_HASH\"#" ${scriptDir}/default.nix
+
+update-source-version pgadmin4 "$newest_version" --print-changes
+touch $TMPDIR/.done
diff --git a/pkgs/tools/admin/pgadmin/check-system-config-dir.patch b/pkgs/tools/admin/pgadmin/check-system-config-dir.patch
deleted file mode 100644
index ce1778f32599..000000000000
--- a/pkgs/tools/admin/pgadmin/check-system-config-dir.patch
+++ /dev/null
@@ -1,15 +0,0 @@
---- a/web/pgadmin/evaluate_config.py      2023-04-11 17:36:46.000000000 +0200
-+++ b/web/pgadmin/evaluate_config.py    2023-04-14 09:54:33.496434314 +0200
-@@ -76,6 +76,12 @@
-         custom_config_settings.update(config_system_settings)
-     except ImportError:
-         pass
-+    except PermissionError:
-+        print(f"Permission denied to open {str(system_config_dir + '/config_system.py')}. \n \
-+              If you are running pgadmin4-desktopmode please make sure you disable  \n \
-+              the pgadmin NixOS module first. If you rely on settings in \n \
-+              {str(system_config_dir + '/config_system.py')}, please check the correct permissions.")
-+        pass
-
-
- def evaluate_and_patch_config(config: dict) -> dict:
diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
deleted file mode 100644
index 894d1e0061d3..000000000000
--- a/pkgs/tools/admin/pgadmin/default.nix
+++ /dev/null
@@ -1,277 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  zlib,
-  nixosTests,
-  postgresqlTestHook,
-  postgresql,
-  yarn-berry_4,
-  nodejs,
-  autoconf,
-  automake,
-  libtool,
-  libpng,
-  nasm,
-  pkg-config,
-  stdenv,
-  server-mode ? true,
-}:
-
-let
-  pname = "pgadmin";
-  version = "9.6";
-  yarnHash = "sha256-G3iG11nPEtco7FJe1H4s85tMpHqmUgPbj68gADBqDfY=";
-
-  src = fetchFromGitHub {
-    owner = "pgadmin-org";
-    repo = "pgadmin4";
-    rev = "REL-${lib.versions.major version}_${lib.versions.minor version}";
-    hash = "sha256-9WYyfioDb2eDf4oeMQ0kF/NUOuwki5gVZjlmels/+1g=";
-  };
-
-  # keep the scope, as it is used throughout the derivation and tests
-  # this also makes potential future overrides easier
-  pythonPackages = python3.pkgs.overrideScope (final: prev: { });
-
-  # don't bother to test kerberos authentication
-  # skip tests on macOS which fail due to an error in keyring, see https://github.com/NixOS/nixpkgs/issues/281214
-  skippedTests = builtins.concatStringsSep "," (
-    [ "browser.tests.test_kerberos_with_mocking" ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "browser.server_groups.servers.tests.test_all_server_get"
-      "browser.server_groups.servers.tests.test_check_connect"
-      "browser.server_groups.servers.tests.test_check_ssh_mock_connect"
-      "browser.server_groups.servers.tests.test_is_password_saved"
-    ]
-  );
-in
-
-pythonPackages.buildPythonApplication rec {
-  inherit pname version src;
-  missingHashes = ./missing-hashes.json;
-
-  offlineCache = yarn-berry_4.fetchYarnBerryDeps {
-    inherit missingHashes;
-    src = src + "/web";
-    hash = yarnHash;
-  };
-
-  # from Dockerfile
-  CPPFLAGS = "-DPNG_ARM_NEON_OPT=0";
-
-  format = "setuptools";
-
-  patches = [
-    # Expose setup.py for later use
-    ./expose-setup.py.patch
-    # check for permission of /etc/pgadmin/config_system and don't fail
-    ./check-system-config-dir.patch
-  ];
-
-  postPatch = ''
-    # patching Makefile, so it doesn't try to build sphinx documentation here
-    # (will do so later)
-    substituteInPlace Makefile \
-      --replace-fail 'LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 $(MAKE) -C docs/en_US -f Makefile.sphinx html' "true"
-
-    # fix document which refers a non-existing document and fails
-    substituteInPlace docs/en_US/contributions.rst \
-      --replace-fail "code_snippets" ""
-    # relax dependencies
-    sed 's|==|>=|g' -i requirements.txt
-    # fix extra_require error with "*" in match
-    sed 's|*|0|g' -i requirements.txt
-    substituteInPlace pkg/pip/setup_pip.py \
-      --replace-fail "req = req.replace('psycopg[c]', 'psycopg[binary]')" "req = req"
-    ${lib.optionalString (!server-mode) ''
-      substituteInPlace web/config.py \
-        --replace-fail "SERVER_MODE = True" "SERVER_MODE = False"
-    ''}
-  '';
-
-  dontYarnBerryInstallDeps = true;
-  preBuild = ''
-    # Adapted from pkg/pip/build.sh
-    echo Creating required directories...
-    mkdir -p pip-build/pgadmin4/docs
-
-    echo Building the documentation
-    cd docs/en_US
-    sphinx-build -W -b html -d _build/doctrees . _build/html
-
-    # Build the clean tree
-    cd ..
-    cp -r * ../pip-build/pgadmin4/docs
-    for DIR in `ls -d ??_??/`
-    do
-      if [ -d ''${DIR}_build/html ]; then
-          mkdir -p ../pip-build/pgadmin4/docs/''${DIR}_build
-          cp -R ''${DIR}_build/html ../pip-build/pgadmin4/docs/''${DIR}_build
-      fi
-    done
-    cd ../
-
-    echo Building the web frontend...
-    cd web
-    (
-    export LD=$CC # https://github.com/imagemin/optipng-bin/issues/108
-    yarnBerryConfigHook
-    )
-    yarn webpacker
-    cp -r * ../pip-build/pgadmin4
-    # save some disk space
-    rm -rf ../pip-build/pgadmin4/node_modules
-
-    cd ..
-
-    echo Creating distro config...
-    echo HELP_PATH = \'../../docs/en_US/_build/html/\' > pip-build/pgadmin4/config_distro.py
-    echo MINIFY_HTML = False >> pip-build/pgadmin4/config_distro.py
-
-    echo Creating manifest...
-    echo recursive-include pgadmin4 \* > pip-build/MANIFEST.in
-
-    echo Building wheel...
-    cd pip-build
-    # copy non-standard setup.py to local directory
-    # so setuptools-build-hook can call it
-    cp -v ../pkg/pip/setup_pip.py setup.py
-  '';
-
-  nativeBuildInputs = with pythonPackages; [
-    cython
-    pip
-    sphinx
-    yarn-berry_4
-    yarn-berry_4.yarnBerryConfigHook
-    nodejs
-  ];
-
-  buildInputs = [
-    zlib
-    pythonPackages.wheel
-  ];
-
-  propagatedBuildInputs = with pythonPackages; [
-    flask
-    flask-login
-    flask-mail
-    flask-migrate
-    flask-sqlalchemy
-    flask-wtf
-    flask-compress
-    passlib
-    pytz
-    simplejson
-    sqlparse
-    wtforms
-    flask-paranoid
-    psutil
-    psycopg
-    python-dateutil
-    sqlalchemy
-    itsdangerous
-    flask-security
-    bcrypt
-    cryptography
-    sshtunnel
-    ldap3
-    flask-babel
-    gssapi
-    flask-socketio
-    eventlet
-    user-agents
-    wheel
-    authlib
-    qrcode
-    pillow
-    pyotp
-    botocore
-    boto3
-    azure-mgmt-subscription
-    azure-mgmt-rdbms
-    azure-mgmt-resource
-    azure-identity
-    sphinxcontrib-youtube
-    dnspython
-    google-auth-oauthlib
-    google-api-python-client
-    keyring
-    typer
-    rich
-    jsonformatter
-    libgravatar
-    setuptools
-  ];
-
-  passthru.tests = {
-    inherit (nixosTests) pgadmin4;
-  };
-
-  nativeCheckInputs = [
-    postgresqlTestHook
-    postgresql
-    pythonPackages.testscenarios
-    pythonPackages.selenium
-  ];
-
-  # sandboxing issues on aarch64-darwin, see https://github.com/NixOS/nixpkgs/issues/198495
-  doCheck = !postgresqlTestHook.meta.broken;
-
-  checkPhase = ''
-    runHook preCheck
-
-    ## Setup ##
-
-    # pgadmin needs a home directory to save the configuration
-    export HOME=$TMPDIR
-    cd pgadmin4
-
-    # set configuration for postgresql test
-    # also ensure Server Mode is set to false. If not, the tests will fail, since pgadmin expects read/write permissions
-    # in /var/lib/pgadmin and /var/log/pgadmin
-    # see https://github.com/pgadmin-org/pgadmin4/blob/fd1c26408bbf154fa455a49ee5c12895933833a3/web/regression/runtests.py#L217-L226
-    cp -v regression/test_config.json.in regression/test_config.json
-    substituteInPlace regression/test_config.json --replace-fail "localhost" "$PGHOST"
-    substituteInPlace regression/runtests.py --replace-fail "builtins.SERVER_MODE = None" "builtins.SERVER_MODE = False"
-
-    ## Browser test ##
-    python regression/runtests.py --pkg browser --exclude ${skippedTests}
-
-    ## Reverse engineered SQL test ##
-    python regression/runtests.py --pkg resql
-
-    runHook postCheck
-  '';
-
-  meta = {
-    description = "Administration and development platform for PostgreSQL${
-      lib.optionalString (!server-mode) ". Desktop Mode"
-    }";
-    longDescription = ''
-      pgAdmin 4 is designed to meet the needs of both novice and experienced Postgres users alike,
-      providing a powerful graphical interface that simplifies the creation, maintenance and use of database objects.
-      ${
-        if server-mode then
-          ''
-            This version is build with SERVER_MODE set to True (the default). It will require access to `/var/lib/pgadmin`
-            and `/var/log/pgadmin`. This is the default version for the NixOS module `services.pgadmin`.
-            This should NOT be used in combination with the `pgadmin4-desktopmode` package as they will interfere.
-          ''
-        else
-          ''
-            This version is build with SERVER_MODE set to False. It will require access to `~/.pgadmin/`. This version is suitable
-            for single-user deployment or where access to `/var/lib/pgadmin` cannot be granted or the NixOS module cannot be used (e.g. on MacOS).
-            This should NOT be used in combination with the NixOS module `pgadmin` as they will interfere.
-          ''
-      }
-    '';
-    homepage = "https://www.pgadmin.org/";
-    license = lib.licenses.mit;
-    changelog = "https://www.pgadmin.org/docs/pgadmin4/latest/release_notes_${lib.versions.major version}_${lib.versions.minor version}.html";
-    maintainers = with lib.maintainers; [ gador ];
-    mainProgram = "pgadmin4";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/admin/pgadmin/expose-setup.py.patch b/pkgs/tools/admin/pgadmin/expose-setup.py.patch
deleted file mode 100644
index 67e588c5be83..000000000000
--- a/pkgs/tools/admin/pgadmin/expose-setup.py.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/pkg/pip/setup_pip.py b/pkg/pip/setup_pip.py
-index c65795b10..e56b6a6f3 100644
---- a/pkg/pip/setup_pip.py
-+++ b/pkg/pip/setup_pip.py
-@@ -101,7 +101,7 @@ setup(
-
-     entry_points={
-         'console_scripts': ['pgadmin4=pgadmin4.pgAdmin4:main',
--                            'pgadmin4-cli=pgadmin4.setup:main'],
-+                            'pgadmin4-cli=pgadmin4.setup:app'],
-     },
-
- )
-diff --git a/web/pgadmin/model/__init__.py b/web/pgadmin/model/__init__.py
-index 4c36dd1..a492365 100644
---- a/web/pgadmin/model/__init__.py
-+++ b/web/pgadmin/model/__init__.py
-@@ -23,7 +23,6 @@ from flask_sqlalchemy import SQLAlchemy
- from sqlalchemy.ext.mutable import MutableDict
- import sqlalchemy.types as types
- import uuid
--import config
-
- ##########################################################################
- #
-@@ -41,10 +40,12 @@ SCHEMA_VERSION = 35
- #
- ##########################################################################
-
-+# hardcode poolsize and max_overflow due to a circular import (config imports model,
-+# model now tries to import config)
- db = SQLAlchemy(
-     engine_options={
--        'pool_size': config.CONFIG_DATABASE_CONNECTION_POOL_SIZE,
--        'max_overflow': config.CONFIG_DATABASE_CONNECTION_MAX_OVERFLOW})
-+        'pool_size': 5,
-+        'max_overflow': 100})
-
-
- USER_ID = 'user.id'
diff --git a/pkgs/tools/admin/pgadmin/missing-hashes.json b/pkgs/tools/admin/pgadmin/missing-hashes.json
deleted file mode 100644
index 05460a63f4a7..000000000000
--- a/pkgs/tools/admin/pgadmin/missing-hashes.json
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  "@img/sharp-darwin-arm64@npm:0.34.3": "c5ed848f3cecaced50be6d1805cfb23586299f119a9917880c3f590b7ddd54b930e493c73480d13452503101168f92a0dc85ccc5b19b330470a5fe69e1fcf206",
-  "@img/sharp-darwin-x64@npm:0.34.3": "7e892ca052c8eb9002fb6e86e0a7893aff909e0f203f6ada7a67f4ca7e189631203189700a498ab3401280f5c042f5b08c3f7bc713192a97228864e9c4527743",
-  "@img/sharp-libvips-darwin-arm64@npm:1.2.0": "35d0d475da11fdfd7f5b5f7f1de4376ac04de6d6e0879833f71b2fa305b9d58c96ee464cf234060506ef9b1e2eabe5c09c302e818f8899b2ced1fcb7f85c01eb",
-  "@img/sharp-libvips-darwin-x64@npm:1.2.0": "e853f3b8a19d815af553b703e1d6d70abec525c61f3f19cc8a9d50d3749bc563b7f255307709b7c0836f76b110948489d3a9a3932d2fbc1775a083a56979bf56",
-  "@img/sharp-libvips-linux-arm64@npm:1.2.0": "ec53e3e62c9351e28ea0e4c26a1d8ab257ac003e8184b1757b79c2a240baecec2452e0dbca08c8227fd01c498801c428230261fdb86198e873e07347d741c3c7",
-  "@img/sharp-libvips-linux-arm@npm:1.2.0": "a2f9822cb2ac5b315f2a02c59ebdb235f6c45251207795f83f1a92db696a9deced882dc752bdddd1eab98da5d7d1d1e9968ae142313ff09960b7ae30b760ba07",
-  "@img/sharp-libvips-linux-ppc64@npm:1.2.0": "e90e1c46e6020f3a96562dd526549af2fabff46a1576f2e7af003be4b5efeb6fc8caa8e303e2eeb58129c938be31e0bf067736072479f2298152230cecd5fce4",
-  "@img/sharp-libvips-linux-s390x@npm:1.2.0": "2cf62c8b285effd3a3ec8854bc5fd78af162459294a6d9847af33d6bdeacfbad81cb0bec68b76889b148306a8a28492b4d44e6c96b778d0879349180191d758d",
-  "@img/sharp-libvips-linux-x64@npm:1.2.0": "ca342d07d1f0d22559f26bdcc0354f87a845ef19c69c22e37d9e23d71de15159f50d01183e8e7ea75e0ccfb6c7be9406741414a1f3534ec4aba10e51f0d7dffd",
-  "@img/sharp-libvips-linuxmusl-arm64@npm:1.2.0": "aa248f0c8602b0a17fdb5c1b00ce7dbb09f05b94a45ee7f226eaebfa459d4ee3fd407c62244902e15699927943c511a7fe045b575185ecc9b585987b64ae6cb1",
-  "@img/sharp-libvips-linuxmusl-x64@npm:1.2.0": "811071647c5129a1ead1e54b8f4672061bbbc1177d1d49127c755848e81f21bcbf5bf438c0e53118e731be5e000235904de3b5cf305053de015b56609a059371",
-  "@img/sharp-linux-arm64@npm:0.34.3": "3e8d53f54789b3d98dc14bf696917ff50f8c8c355aedc0dc90890ca764259bafec7390eabe262ce843eab8b74e0c128858128ce614e0b85dcba28d6b9ce3ea3f",
-  "@img/sharp-linux-arm@npm:0.34.3": "563c48ee129e5f3c6afed71ffba9c79a4369e7967e7b3a4a97d9b1e5aefa511873d3cd7a568ec42cd5968ea76f89ab93ee65c1363170af50559b620bfdb89d5b",
-  "@img/sharp-linux-ppc64@npm:0.34.3": "5973f8c522f33f826efff4052e253ec554882db54421a00f2636594e9ccc27e16dfb865f8de101678cb07b1a2d31b516ce4a88b65132ecc1101d07b6cc1bd571",
-  "@img/sharp-linux-s390x@npm:0.34.3": "284d2fcd9cc297b27ec135b0c63d5a6170cb17be378d92c75ec19b6034e7ed5801cab04ca17d445a80b073d67c4f9fe809334f5d4edf533c2d81d66d5d882ef3",
-  "@img/sharp-linux-x64@npm:0.34.3": "a370c04ca6d4145e6d6529d84b133d80e88d408e4483ba168e5993e5b4c0cbd2db57d4e53aca0bfa43320b571ff8bd70c22d8d7f5fadb5e5df1ded91393ae71d",
-  "@img/sharp-linuxmusl-arm64@npm:0.34.3": "c63d8afda1a7d4810bdc19473b6235313d923f8763a8dfc182465b63b8e4805769a9e92a8b2136f0235e07ae1b1ab63adfa904bb833d64f0495108dfc180a475",
-  "@img/sharp-linuxmusl-x64@npm:0.34.3": "9500e8f5d0ab96395a8d522920f25d4376d928ec58e88b3a5dbce5249c26efec046d20845bee8e9233fbff5287cfa979cfc079bc608342d257a6827be6cc0322",
-  "@img/sharp-wasm32@npm:0.34.3": "840dd97d3151b2189c3d0ee0746c139cbdd0441d5d5dfc87d2dd9970fc2c5448a3815c3110c64009998d165ca6dc7b5d58811b98b2c1e4ab0a1eb5ad97275f1e",
-  "@img/sharp-win32-arm64@npm:0.34.3": "adc7d18a8334ca1fea09c877dc9493e75a9018f73dc63038c8ccef7535a272c0aa3c2a9867a49a223703747149fb1fe57ef8580dd6098f0f33c602a876a48e1b",
-  "@img/sharp-win32-ia32@npm:0.34.3": "eef220adf1240429f72d9a9aadc22ccb741889785fa025396cfed41603364990b5f3841cee4d60525b22e65f36c7416297581300c873268fe2b7bb67087ada73",
-  "@img/sharp-win32-x64@npm:0.34.3": "5a5d2624bea7a31393b5a89738ad22a2b020a67f5e5b9eb40063510b514e8516b0fb4e320ff9eb1d32fa2ee3b4c3a0387333d051da28d93957116cbbd63b5fe0",
-  "@unrs/resolver-binding-android-arm-eabi@npm:1.11.0": "c1b6a9231008b88b21ae121b947704c933bed766f429ee30e464ce8602793ad8420dee1107e5a389d358b9fb9130c1c04a45c54fd23f76fffc148322f77aac21",
-  "@unrs/resolver-binding-android-arm64@npm:1.11.0": "30870e5ceee3dd1be8150d1c7d719bd459ebdc1c7134e0fdf1f0864f15d395d490966373895728dc05a56ea19acce6a210826acce7fb4ae2806805b04204498b",
-  "@unrs/resolver-binding-darwin-arm64@npm:1.11.0": "050dee0e5fdbcb4104dba8ecdff32a37abc349406fd3f20f7aa5b90eff446db7791a948c9d508d0f801c21d697d88082d974ebd7eb034257bacfd1b91c9e52fa",
-  "@unrs/resolver-binding-darwin-x64@npm:1.11.0": "c88bd64753d75539d66fb149f190edafb6415cf178619b27d778b98f6aeb1c538730842f522b7ce0b209ed07c73644d729c55883b3d854317c8395c1e36325e9",
-  "@unrs/resolver-binding-freebsd-x64@npm:1.11.0": "f0da5e7d2ddc0c6af523741dc0395340c7cd908510c342a0e8a20e2281fdc7e9b965339d1a337cf358883a3e41b393e26315950c9ab3594c342a758065e83f01",
-  "@unrs/resolver-binding-linux-arm-gnueabihf@npm:1.11.0": "e3379d1e50209ea97066f7e275285fa9fdafe51e0b55786283cf72f6fde0d7b2bcbadf5443f8fe4d4852033ee9737ea4965b768660fb8fe5424f8df383eb1e63",
-  "@unrs/resolver-binding-linux-arm-musleabihf@npm:1.11.0": "af37c332162f948867da2ce5c0cf2482447d3458437116f90e9a7bdbfb69ff7ce64151c5aacd6b82ad0d0b49bbca13cca098bc448fe736e7b2451d3def580dcc",
-  "@unrs/resolver-binding-linux-arm64-gnu@npm:1.11.0": "9b0b1649b6493af4383e92453699f970acce726e69f666ba9f23ee7cd43393bce56ed18aa1d7d54550e17e46cd814eb2fd5a78fab64b2794b2647bc6f081f38a",
-  "@unrs/resolver-binding-linux-arm64-musl@npm:1.11.0": "defe8b45c1700d577cc5d7b672bbde3b22b5e8ceaa9778742c7b6735665e9e778cc4223a230a8d6c8175ece6bbe896dfb4c142be9f4c9dac35bd8c131ae0bb23",
-  "@unrs/resolver-binding-linux-ppc64-gnu@npm:1.11.0": "14ef4060c46d15b656e8b9d76da3d52251e9b2ac9e72036d6563cea82912cfb3c1ec054772641427e2422d8701275692c8820be8870feea710de212ecb286c43",
-  "@unrs/resolver-binding-linux-riscv64-gnu@npm:1.11.0": "b781e07bbdf954976f057242b5b450c85866b6cafbad316dfde45f7ef323b55ce85127cd1275e180efa091046347edb1486b7e551eb3f0f2ff462668998e426b",
-  "@unrs/resolver-binding-linux-riscv64-musl@npm:1.11.0": "be1be1eee6f46549473392ed8f0625127e1cad3aa5bc4979d9e1d9bbb99274b78451aab2318b3e2573be1096f845a3d4014de1888f6055b0135596bc8a475311",
-  "@unrs/resolver-binding-linux-s390x-gnu@npm:1.11.0": "1ec2f875f3548dc1646ab6a2a5d3143872b15797ac11842aff61f01c90c7239752fe2e634ce8da6f8908630a8132a0e0e0c3cff45719802fec464d53fcb1e64d",
-  "@unrs/resolver-binding-linux-x64-gnu@npm:1.11.0": "1257c1d3d37a1b47d0b50f68ebe6401f5f38f2a95635e475178a159c95c9a8c78fe6455bb93ff2dfc7885174e15b4df8d3fcba3f1dfa6a65662d9ec92eb7c34d",
-  "@unrs/resolver-binding-linux-x64-musl@npm:1.11.0": "af64c0803ac865d8726c45ed9208110d8720df441ed5da6b0a9667ecb963c7cd3e3ee5bccc7a97e73793e30dd7421e468560428e73469ad1513ed4c76441ee3d",
-  "@unrs/resolver-binding-wasm32-wasi@npm:1.11.0": "7172db7c1cd756c95ba7ba6f49526ac7be03960cd7928ec9fd5c757001d28fa2bf652a31671ac3b131bb37e627bd4b6f592023a9f5b6b820f33ad93cc6b88acf",
-  "@unrs/resolver-binding-win32-arm64-msvc@npm:1.11.0": "a0ffc06551498f263547a3371252f2ff8ce38da28f726ae8d6c4e1be8e968596e0b3fad8fadcc01856bde845733a8527d4b55727b9fbd1774da5728423a76181",
-  "@unrs/resolver-binding-win32-ia32-msvc@npm:1.11.0": "64478bb41d415cd2ac220b3518e286e24bbb18f50083545d1d8a40b565caaa24d72f43fb79c57f1ca919591870e27289ddf3c69cb5b763fd686c354fdd1e6e1b",
-  "@unrs/resolver-binding-win32-x64-msvc@npm:1.11.0": "9b44241725f19ba4aeb9377f7be3153b3e36971f9224b502921cffb72122ed9fa9f7b0a77e3bd6ec941c18f8b161782b4e8ea43eafc61e9d575d40c4c88c367b"
-}
diff --git a/pkgs/tools/admin/pgadmin/update.sh b/pkgs/tools/admin/pgadmin/update.sh
deleted file mode 100755
index 734853b4af1a..000000000000
--- a/pkgs/tools/admin/pgadmin/update.sh
+++ /dev/null
@@ -1,69 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl wget jq common-updater-scripts yarn-berry_4 yarn-berry_4.yarn-berry-fetcher
-
-set -eu -o pipefail
-
-TMPDIR=/tmp/pgadmin-update-script
-
-cleanup() {
-  if [ -e $TMPDIR/.done ]
-  then
-    rm -rf "$TMPDIR"
-  else
-    echo
-    read -p "Script exited prematurely. Do you want to delete the temporary directory $TMPDIR ? " -n 1 -r
-    echo
-    if [[ $REPLY =~ ^[Yy]$ ]]
-    then
-      rm -rf "$TMPDIR"
-    fi
-  fi
-}
-
-trap cleanup EXIT
-
-scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
-nixpkgs=$(realpath "$scriptDir"/../../../..)
-
-newest_version="$(curl -s https://www.pgadmin.org/versions.json | jq -r .pgadmin4.version)"
-old_version=$(nix-instantiate --eval -E "(import \"$nixpkgs\" { config = {}; overlays = []; }).pgadmin4.version" | tr -d '"')
-url="https://ftp.postgresql.org/pub/pgadmin/pgadmin4/v${newest_version}/source/pgadmin4-${newest_version}.tar.gz"
-
-if [[ $newest_version == $old_version ]]; then
-  printf "Already at latest version $newest_version\n"
-  exit 0
-fi
-printf "New version: $newest_version \n"
-
-# don't use mktemp, so if a network error happens, we can resume from there
-mkdir -p $TMPDIR
-pushd $TMPDIR
-wget -c $url
-tar -xzf "pgadmin4-$newest_version.tar.gz"
-cd "pgadmin4-$newest_version/web"
-
-printf "Will now generate the hash. This will download the packages to the nix store and also take some time\n"
-yarn-berry-fetcher missing-hashes yarn.lock > missing-hashes.json
-if [[ $(wc -l <missing-hashes.json) -ge 2 ]]; then
-  YARN_HASH=$(yarn-berry-fetcher prefetch yarn.lock missing-hashes.json)
-else
-  YARN_HASH=$(yarn-berry-fetcher prefetch yarn.lock)
-fi
-printf "Done\n"
-
-if [[ -f missing-hashes.json ]]; then
-  if [[ ! -f "$nixpkgs/pkgs/tools/admin/pgadmin/missing-hashes.json" ]]; then
-    printf "PLEASE NOTE: FIRST TIME OF FINDING MISSING HASHES!"
-    printf "Please add \"missingHashes = ./missing-hashes.json\" to pgadmin derivation"
-  fi
-  printf "Copy files to nixpkgs\n"
-  cp missing-hashes.json "$nixpkgs/pkgs/tools/admin/pgadmin/"
-fi
-
-printf "Done\n"
-popd
-
-sed -i -E -e "s#yarnHash = \".*\"#yarnHash = \"$YARN_HASH\"#" ${scriptDir}/default.nix
-
-update-source-version pgadmin4 "$newest_version" --print-changes
-touch $TMPDIR/.done
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 862b7fb44364..bbbedf07101f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16535,9 +16535,7 @@ with pkgs;
 
   resp-app = libsForQt5.callPackage ../applications/misc/resp-app { };
 
-  pgadmin4 = callPackage ../tools/admin/pgadmin { };
-
-  pgadmin4-desktopmode = callPackage ../tools/admin/pgadmin { server-mode = false; };
+  pgadmin4-desktopmode = pgadmin4.override { server-mode = false; };
 
   pgmodeler = qt6Packages.callPackage ../applications/misc/pgmodeler { };
 
