From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stalwart_1_0: renamed to stalwart_1; stalwart_1_0.webui: renamed to stalwart_1.webui; stalwart_1_0.spam-filter: renamed to stalwart_1.spam-filter
Date: Mon, 02 Nov 2026 18:41:48 +0000
Message-ID: <582349.patch.54c8b4ff25c3@nixpkgs.nixlore.dev>
In-Reply-To: <582349@nixpkgs.nixlore.dev>
References: <582349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582349/commits/54c8b4ff25c32b17e298906d30e39fb2bb55bd60
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart_1/package.nix       | 144 +++++++++++++++++++
 pkgs/by-name/st/stalwart_1/spam-filter.nix   |  54 +++++++
 pkgs/by-name/st/stalwart_1/webui.nix         |  68 +++++++++
 pkgs/by-name/st/stalwart_1_0/package.nix     | 144 -------------------
 pkgs/by-name/st/stalwart_1_0/spam-filter.nix |  54 -------
 pkgs/by-name/st/stalwart_1_0/webui.nix       |  68 ---------
 6 files changed, 266 insertions(+), 266 deletions(-)
 create mode 100644 pkgs/by-name/st/stalwart_1/package.nix
 create mode 100644 pkgs/by-name/st/stalwart_1/spam-filter.nix
 create mode 100644 pkgs/by-name/st/stalwart_1/webui.nix
 delete mode 100644 pkgs/by-name/st/stalwart_1_0/package.nix
 delete mode 100644 pkgs/by-name/st/stalwart_1_0/spam-filter.nix
 delete mode 100644 pkgs/by-name/st/stalwart_1_0/webui.nix

diff --git a/pkgs/by-name/st/stalwart_1/package.nix b/pkgs/by-name/st/stalwart_1/package.nix
new file mode 100644
index 000000000000..aa89ad040796
--- /dev/null
+++ b/pkgs/by-name/st/stalwart_1/package.nix
@@ -0,0 +1,144 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  callPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  _experimental-update-script-combinators,
+
+  aws-lc,
+  bzip2,
+  foundationdb,
+  pkg-config,
+  rocksdb_11_8,
+  rust-jemalloc-sys-unprefixed,
+  sqlite,
+  zstd,
+
+  withFoundationdb ? false,
+  stalwartEnterprise ? false,
+}:
+let
+  rocksdb = rocksdb_11_8;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
+  version = "1.1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "stalwart";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qspkVWx2myrPzctMRrPse3m1tniRe5L7+cAOr8avML8=";
+  };
+
+  cargoHash = "sha256-Wdqv6GAsQZNlt6xdiM/iEyP8WBYK26z0d3fA7iedVoU=";
+
+  env = {
+    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
+    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
+  }
+  //
+    lib.optionalAttrs
+      (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isArmv7))
+      {
+        # Required to fix Stalwart on ARM systems with 16 KB page size.
+        JEMALLOC_SYS_WITH_LG_PAGE = 16;
+      };
+
+  # for jieba-rs's include-flate proc macro
+  depsBuildBuild = [
+    pkg-config
+    zstd
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    aws-lc
+    bzip2
+    rust-jemalloc-sys-unprefixed
+    sqlite
+    zstd
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && withFoundationdb) [ foundationdb ];
+
+  # Issue: https://github.com/stalwartlabs/stalwart/issues/1104
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "sqlite"
+    "postgres"
+    "mysql"
+    "rocks"
+    "s3"
+    "redis"
+    "azure"
+    "nats"
+    "keep"
+  ]
+  ++ lib.optionals withFoundationdb [ "foundationdb" ]
+  ++ lib.optionals stalwartEnterprise [ "enterprise" ];
+
+  cargoBuildFlags = [
+    "-p"
+    "stalwart"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  # Since 0.16.27 -> 1.0.0, tests have been deleted from upstream and only accessible in a private repository [1].
+  # Therefore, removing all code related to setting up test infra to clean up module, and disable doCheck.
+  #  [1] https://stalw.art/blog/protecting-stalwart/
+  doCheck = false;
+
+  postInstall = ''
+    mkdir -p $out/etc/stalwart
+
+    mkdir -p $out/lib/systemd/system
+
+    substitute resources/systemd/stalwart-mail.service $out/lib/systemd/system/stalwart.service \
+      --replace-fail "__PATH__" "$out"
+  '';
+
+  passthru = {
+    inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
+    webui = callPackage ./webui.nix { };
+    spam-filter = callPackage ./spam-filter.nix { };
+    # subpackages have distinct version numbers, so we can't use nix-update's `--subpackage`
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script { })
+      (nix-update-script { attrPath = "stalwart_1.webui"; })
+      (nix-update-script { attrPath = "stalwart_1.spam-filter"; })
+    ];
+  };
+
+  meta = {
+    description = "Secure, modern, all-in-one mail and collaboration server";
+    longDescription = ''
+      Secure, scalable and fluent in every protocol (IMAP, JMAP, SMTP, CalDAV, CardDAV, WebDAV).
+    '';
+    homepage = "https://github.com/stalwartlabs/stalwart";
+    changelog = "https://github.com/stalwartlabs/stalwart/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = [
+      lib.licenses.agpl3Only
+    ]
+    ++ lib.optionals stalwartEnterprise [
+      lib.licenses.stalwart
+    ];
+    maxSilent = 14400; # 4 hours
+    mainProgram = "stalwart";
+    maintainers = with lib.maintainers; [
+      happysalada
+      onny
+      oddlama
+      pandapip1
+      norpol
+      debtquity
+    ];
+  };
+})
diff --git a/pkgs/by-name/st/stalwart_1/spam-filter.nix b/pkgs/by-name/st/stalwart_1/spam-filter.nix
new file mode 100644
index 000000000000..0663f150faa6
--- /dev/null
+++ b/pkgs/by-name/st/stalwart_1/spam-filter.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  stalwart_1,
+  nix-update-script,
+  python3,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "spam-filter";
+  version = "3.0.4";
+
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "spam-filter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nfhbbUrhuEWFfMm/MwSW4jc1GZ5fdJQxK6S8lLTnrpE=";
+  };
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ python3 ];
+
+  buildPhase = ''
+    runHook preBuild
+    python3 generate_rules_json.py
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp spam-filter-rules.json.gz $out
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Spam filter module for the Stalwart server";
+    homepage = "https://github.com/stalwartlabs/spam-filter";
+    changelog = "https://github.com/stalwartlabs/spam-filter/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
+    inherit (stalwart_1.meta) maintainers;
+  };
+})
diff --git a/pkgs/by-name/st/stalwart_1/webui.nix b/pkgs/by-name/st/stalwart_1/webui.nix
new file mode 100644
index 000000000000..12e16629a5b6
--- /dev/null
+++ b/pkgs/by-name/st/stalwart_1/webui.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildNpmPackage,
+  zip,
+  stalwart_1,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "webui";
+  version = "2.0.5";
+
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "webui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3kOGg3RGSJeGK4/hX/yxSPcpOs7VhyYCtC7HwuKlk/U=";
+  };
+
+  npmDepsHash = "sha256-AOgnRg8lcNvQUm7kAgdPKgttBj78pUz0oFU26C/7Z6A=";
+  __structuredAttrs = true;
+
+  env = {
+    # https://github.com/stalwartlabs/webui/tree/main#environment-variables
+    # https://github.com/stalwartlabs/webui/blob/main/.env.development
+    VITE_API_BASE_URL = "";
+  };
+
+  nativeBuildInputs = [ zip ];
+  preBuild = ''
+    rm .env.development
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cd dist
+    zip -r $out/webui.zip *
+    cd ..
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Stalwart WebUI";
+    longDescription = ''
+      Stalwart WebUI is schema-driven single-page application for administering Stalwart.
+
+      After authentication the panel fetches a JSON schema from the server and dynamically
+      generates all forms, lists, navigation, and layouts from that schema. Nothing is hardcoded.
+    '';
+    homepage = "https://github.com/stalwartlabs/webui";
+    changelog = "https://github.com/stalwartlabs/webui/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.OR [
+      lib.licenses.agpl3Only
+      {
+        fullName = "Stalwart Enterprise License 2.0 (SELv2) Agreement";
+        url = "https://github.com/stalwartlabs/webui/blob/main/LICENSES/LicenseRef-SEL.txt";
+        free = false;
+        redistributable = false;
+      }
+    ];
+    inherit (stalwart_1.meta) maintainers;
+  };
+})
diff --git a/pkgs/by-name/st/stalwart_1_0/package.nix b/pkgs/by-name/st/stalwart_1_0/package.nix
deleted file mode 100644
index 28304dd4e9fc..000000000000
--- a/pkgs/by-name/st/stalwart_1_0/package.nix
+++ /dev/null
@@ -1,144 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  callPackage,
-  fetchFromGitHub,
-  nix-update-script,
-  _experimental-update-script-combinators,
-
-  aws-lc,
-  bzip2,
-  foundationdb,
-  pkg-config,
-  rocksdb_11_8,
-  rust-jemalloc-sys-unprefixed,
-  sqlite,
-  zstd,
-
-  withFoundationdb ? false,
-  stalwartEnterprise ? false,
-}:
-let
-  rocksdb = rocksdb_11_8;
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "1.1.1";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "stalwartlabs";
-    repo = "stalwart";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-qspkVWx2myrPzctMRrPse3m1tniRe5L7+cAOr8avML8=";
-  };
-
-  cargoHash = "sha256-Wdqv6GAsQZNlt6xdiM/iEyP8WBYK26z0d3fA7iedVoU=";
-
-  env = {
-    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
-    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
-  }
-  //
-    lib.optionalAttrs
-      (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isArmv7))
-      {
-        # Required to fix Stalwart on ARM systems with 16 KB page size.
-        JEMALLOC_SYS_WITH_LG_PAGE = 16;
-      };
-
-  # for jieba-rs's include-flate proc macro
-  depsBuildBuild = [
-    pkg-config
-    zstd
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    rustPlatform.bindgenHook
-  ];
-
-  buildInputs = [
-    aws-lc
-    bzip2
-    rust-jemalloc-sys-unprefixed
-    sqlite
-    zstd
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && withFoundationdb) [ foundationdb ];
-
-  # Issue: https://github.com/stalwartlabs/stalwart/issues/1104
-  buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "sqlite"
-    "postgres"
-    "mysql"
-    "rocks"
-    "s3"
-    "redis"
-    "azure"
-    "nats"
-    "keep"
-  ]
-  ++ lib.optionals withFoundationdb [ "foundationdb" ]
-  ++ lib.optionals stalwartEnterprise [ "enterprise" ];
-
-  cargoBuildFlags = [
-    "-p"
-    "stalwart"
-  ];
-  cargoTestFlags = finalAttrs.cargoBuildFlags;
-
-  # Since 0.16.27 -> 1.0.0, tests have been deleted from upstream and only accessible in a private repository [1].
-  # Therefore, removing all code related to setting up test infra to clean up module, and disable doCheck.
-  #  [1] https://stalw.art/blog/protecting-stalwart/
-  doCheck = false;
-
-  postInstall = ''
-    mkdir -p $out/etc/stalwart
-
-    mkdir -p $out/lib/systemd/system
-
-    substitute resources/systemd/stalwart-mail.service $out/lib/systemd/system/stalwart.service \
-      --replace-fail "__PATH__" "$out"
-  '';
-
-  passthru = {
-    inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
-    webui = callPackage ./webui.nix { };
-    spam-filter = callPackage ./spam-filter.nix { };
-    # subpackages have distinct version numbers, so we can't use nix-update's `--subpackage`
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (nix-update-script { attrPath = "stalwart_1_0.webui"; })
-      (nix-update-script { attrPath = "stalwart_1_0.spam-filter"; })
-    ];
-  };
-
-  meta = {
-    description = "Secure, modern, all-in-one mail and collaboration server";
-    longDescription = ''
-      Secure, scalable and fluent in every protocol (IMAP, JMAP, SMTP, CalDAV, CardDAV, WebDAV).
-    '';
-    homepage = "https://github.com/stalwartlabs/stalwart";
-    changelog = "https://github.com/stalwartlabs/stalwart/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = [
-      lib.licenses.agpl3Only
-    ]
-    ++ lib.optionals stalwartEnterprise [
-      lib.licenses.stalwart
-    ];
-    maxSilent = 14400; # 4 hours
-    mainProgram = "stalwart";
-    maintainers = with lib.maintainers; [
-      happysalada
-      onny
-      oddlama
-      pandapip1
-      norpol
-      debtquity
-    ];
-  };
-})
diff --git a/pkgs/by-name/st/stalwart_1_0/spam-filter.nix b/pkgs/by-name/st/stalwart_1_0/spam-filter.nix
deleted file mode 100644
index 41da0fb611d5..000000000000
--- a/pkgs/by-name/st/stalwart_1_0/spam-filter.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenvNoCC,
-  stalwart_1_0,
-  nix-update-script,
-  python3,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "spam-filter";
-  version = "3.0.4";
-
-  src = fetchFromGitHub {
-    owner = "stalwartlabs";
-    repo = "spam-filter";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-nfhbbUrhuEWFfMm/MwSW4jc1GZ5fdJQxK6S8lLTnrpE=";
-  };
-
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [ python3 ];
-
-  buildPhase = ''
-    runHook preBuild
-    python3 generate_rules_json.py
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out
-    cp spam-filter-rules.json.gz $out
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Spam filter module for the Stalwart server";
-    homepage = "https://github.com/stalwartlabs/spam-filter";
-    changelog = "https://github.com/stalwartlabs/spam-filter/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license =
-      with lib.licenses;
-      OR [
-        mit
-        asl20
-      ];
-    inherit (stalwart_1_0.meta) maintainers;
-  };
-})
diff --git a/pkgs/by-name/st/stalwart_1_0/webui.nix b/pkgs/by-name/st/stalwart_1_0/webui.nix
deleted file mode 100644
index 1c9e38c263f0..000000000000
--- a/pkgs/by-name/st/stalwart_1_0/webui.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  zip,
-  stalwart_1_0,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-buildNpmPackage (finalAttrs: {
-  pname = "webui";
-  version = "2.0.5";
-
-  src = fetchFromGitHub {
-    owner = "stalwartlabs";
-    repo = "webui";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-3kOGg3RGSJeGK4/hX/yxSPcpOs7VhyYCtC7HwuKlk/U=";
-  };
-
-  npmDepsHash = "sha256-AOgnRg8lcNvQUm7kAgdPKgttBj78pUz0oFU26C/7Z6A=";
-  __structuredAttrs = true;
-
-  env = {
-    # https://github.com/stalwartlabs/webui/tree/main#environment-variables
-    # https://github.com/stalwartlabs/webui/blob/main/.env.development
-    VITE_API_BASE_URL = "";
-  };
-
-  nativeBuildInputs = [ zip ];
-  preBuild = ''
-    rm .env.development
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out
-    cd dist
-    zip -r $out/webui.zip *
-    cd ..
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Stalwart WebUI";
-    longDescription = ''
-      Stalwart WebUI is schema-driven single-page application for administering Stalwart.
-
-      After authentication the panel fetches a JSON schema from the server and dynamically
-      generates all forms, lists, navigation, and layouts from that schema. Nothing is hardcoded.
-    '';
-    homepage = "https://github.com/stalwartlabs/webui";
-    changelog = "https://github.com/stalwartlabs/webui/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.OR [
-      lib.licenses.agpl3Only
-      {
-        fullName = "Stalwart Enterprise License 2.0 (SELv2) Agreement";
-        url = "https://github.com/stalwartlabs/webui/blob/main/LICENSES/LicenseRef-SEL.txt";
-        free = false;
-        redistributable = false;
-      }
-    ];
-    inherit (stalwart_1_0.meta) maintainers;
-  };
-})
