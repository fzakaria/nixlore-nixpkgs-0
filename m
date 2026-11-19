From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_1: load default web interface and spam filter rules from store
Date: Thu, 19 Nov 2026 12:04:36 +0000
Message-ID: <590402.patch.a297335526fb@nixpkgs.nixlore.dev>
In-Reply-To: <590402@nixpkgs.nixlore.dev>
References: <590402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590402/commits/a297335526fb4abc491c44f7063fbc49e7a4e784
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Give `pkgs.stalwart_1` new flags to statically build components, rather than
downloading them from GitHub at run-time:

- `withBundledWebui` (default true)
- `withBundledSpamFilter` (default false)

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/st/stalwart_1/env-urls.patch | 160 ++++++++++++++++++++++
 pkgs/by-name/st/stalwart_1/package.nix    | 143 ++++---------------
 pkgs/by-name/st/stalwart_1/unwrapped.nix  | 140 +++++++++++++++++++
 3 files changed, 326 insertions(+), 117 deletions(-)
 create mode 100644 pkgs/by-name/st/stalwart_1/env-urls.patch
 create mode 100644 pkgs/by-name/st/stalwart_1/unwrapped.nix

diff --git a/pkgs/by-name/st/stalwart_1/env-urls.patch b/pkgs/by-name/st/stalwart_1/env-urls.patch
new file mode 100644
index 000000000000..4705613fb7c2
--- /dev/null
+++ b/pkgs/by-name/st/stalwart_1/env-urls.patch
@@ -0,0 +1,160 @@
+diff -ru a/crates/common/src/manager/application.rs d/crates/common/src/manager/application.rs
+--- a/crates/common/src/manager/application.rs	2026-11-26 09:58:15.182639192 +0100
++++ d/crates/common/src/manager/application.rs	2026-11-26 09:58:15.218640286 +0100
+@@ -374,7 +374,8 @@
+         force_refresh: bool,
+         sweep_orphans: bool,
+     ) -> trc::Result<AppRoutes> {
+-        let mut cached = if force_refresh {
++        // Nixpkgs: always reread from the store
++        let mut cached = if force_refresh || self.url.starts_with("file://@storeDir@/") {
+             None
+         } else {
+             match server
+diff -ru a/crates/common/src/manager/defaults.rs d/crates/common/src/manager/defaults.rs
+--- a/crates/common/src/manager/defaults.rs	2026-11-26 09:58:15.167638736 +0100
++++ d/crates/common/src/manager/defaults.rs	2026-11-26 09:58:58.456570134 +0100
+@@ -35,6 +35,24 @@
+ pub const GEO_IPV6: &str =
+     "https://github.com/sapics/ip-location-db/releases/download/latest/user-country-ipv6.csv";
+ 
++const UPSTREAM_WEBUI_URL: &str =
++    "https://github.com/stalwartlabs/webui/releases/download/v2/webui.zip";
++
++const UPSTREAM_SPAM_FILTER_URL: &str =
++    "https://github.com/stalwartlabs/spam-filter/releases/latest/download/spam-filter-rules.json.gz";
++
++// Nixpkgs: get a URL from an environment variable
++#[cfg(not(stalwart_tests))]
++fn env_url(name: &str) -> Option<String> {
++    std::env::var(name).ok().filter(|url| !url.is_empty())
++}
++
++// Nixpkgs: find the URL of a file in the Nix store
++#[cfg(not(stalwart_tests))]
++fn is_nix_store_url(url: &str, file_name: &str) -> bool {
++    url.starts_with("file://@storeDir@/") && url.ends_with(file_name)
++}
++
+ pub trait BootstrapDefaults {
+     fn insert_safe_defaults(&mut self) -> impl Future<Output = ()> + Send;
+ }
+@@ -62,9 +80,8 @@
+                     description: "Stalwart Web Interface".to_string(),
+                     enable: true,
+                     #[cfg(not(feature = "dev_mode"))]
+-                    resource_url:
+-                        "https://github.com/stalwartlabs/webui/releases/download/v2/webui.zip"
+-                            .into(),
++                    resource_url: env_url("STALWART_WEBUI_URL")
++                        .unwrap_or_else(|| UPSTREAM_WEBUI_URL.into()),
+                     #[cfg(feature = "dev_mode")]
+                     resource_url: "file://../webui/.ignore/webui.zip".into(),
+                     url_prefix: Map::new(vec!["/admin".into(), "/account".into()]),
+@@ -75,6 +92,42 @@
+             .await?;
+     }
+ 
++    // Nixpkgs: replace the upstream or Nix store web interface URL in the
++    // database with the URL in `STALWART_WEBUI_URL`
++    #[cfg(not(any(feature = "dev_mode", stalwart_tests)))]
++    if let Some(nix_url) = env_url("STALWART_WEBUI_URL") {
++        for app in bp.registry.list::<Application>().await? {
++            let url = app.object.resource_url.as_str();
++            if url == nix_url
++                || !(url == UPSTREAM_WEBUI_URL || is_nix_store_url(url, "/webui.zip"))
++            {
++                continue;
++            }
++            let old_object = Object {
++                inner: app.object.clone().into(),
++                revision: app.revision,
++            };
++            let new_object = Object {
++                inner: Application {
++                    resource_url: nix_url.clone(),
++                    ..app.object
++                }
++                .into(),
++                revision: app.revision,
++            };
++            let result = bp
++                .registry
++                .write(RegistryWrite::update(app.id.id(), &new_object, &old_object))
++                .await?;
++            if !matches!(result, RegistryWriteResult::Success(_)) {
++                bp.build_warning(
++                    app.id,
++                    format!("Failed to update the web interface URL: {result}"),
++                );
++            }
++        }
++    }
++
+     if is_bootstrap_mode {
+         #[cfg(not(any(feature = "dev_mode", stalwart_tests)))]
+         if bp.registry.count_object(ObjectType::SystemSettings).await? == 0 {
+@@ -553,6 +606,44 @@
+             .await?;
+     }
+ 
++    // Nixpkgs: replace the upstream or Nix store spam filter rules URL in the
++    // database with the URL in `STALWART_SPAM_FILTER_URL`
++    #[cfg(not(stalwart_tests))]
++    {
++        let object_id = ObjectType::SpamSettings.singleton();
++        if let Some(old_object) = bp.registry.get(object_id).await?
++            && let spam = SpamSettings::from(old_object.clone())
++            && let Some(url) = spam.spam_filter_rules_url.as_deref()
++            && let Some(nix_url) = env_url("STALWART_SPAM_FILTER_URL")
++            && url != nix_url
++            && (url == UPSTREAM_SPAM_FILTER_URL
++                || is_nix_store_url(url, "/spam-filter-rules.json.gz"))
++        {
++            let new_object = Object {
++                inner: SpamSettings {
++                    spam_filter_rules_url: Some(nix_url),
++                    ..spam
++                }
++                .into(),
++                revision: old_object.revision,
++            };
++            let result = bp
++                .registry
++                .write(RegistryWrite::update(
++                    object_id.id(),
++                    &new_object,
++                    &old_object,
++                ))
++                .await?;
++            if !matches!(result, RegistryWriteResult::Success(_)) {
++                bp.build_warning(
++                    object_id,
++                    format!("Failed to update the spam filter rules URL: {result}"),
++                );
++            }
++        }
++    }
++
+     #[cfg(not(stalwart_tests))]
+     {
+         use store::write::BatchBuilder;
+Only in d/crates/common/src/manager: defaults.rs.orig
+diff -ru a/crates/registry/src/schema/structs_impl.rs d/crates/registry/src/schema/structs_impl.rs
+--- a/crates/registry/src/schema/structs_impl.rs	2026-11-26 09:58:15.197639648 +0100
++++ d/crates/registry/src/schema/structs_impl.rs	2026-11-26 09:58:58.468252969 +0100
+@@ -67958,7 +67958,13 @@
+             score_reject: Float::new(0.0f64),
+             score_spam: Float::new(5.0f64),
+             trust_replies: true,
+-            spam_filter_rules_url: Some("https://github.com/stalwartlabs/spam-filter/releases/latest/download/spam-filter-rules.json.gz".to_string()),
++            // Nixpkgs: get the default URL from `STALWART_SPAM_FILTER_URL`
++            spam_filter_rules_url: Some(
++                std::env::var("STALWART_SPAM_FILTER_URL")
++                    .ok()
++                    .filter(|url| !url.is_empty())
++                    .unwrap_or_else(|| "https://github.com/stalwartlabs/spam-filter/releases/latest/download/spam-filter-rules.json.gz".to_string()),
++            ),
+             max_body_text: 262144u64,
+             max_attachment_text: 65536u64,
+             max_message_text: 1048576u64,
diff --git a/pkgs/by-name/st/stalwart_1/package.nix b/pkgs/by-name/st/stalwart_1/package.nix
index 66300deb4c22..f71242a2521a 100644
--- a/pkgs/by-name/st/stalwart_1/package.nix
+++ b/pkgs/by-name/st/stalwart_1/package.nix
@@ -1,142 +1,51 @@
 {
   lib,
-  stdenv,
-  rustPlatform,
   callPackage,
-  fetchFromGitHub,
+  symlinkJoin,
+  makeWrapper,
   nix-update-script,
   _experimental-update-script-combinators,
 
-  aws-lc,
-  bzip2,
-  pkg-config,
-  rocksdb_11_8,
-  rust-jemalloc-sys-unprefixed,
-  sqlite,
-  zstd,
-
   stalwartEnterprise ? false,
+  withBundledWebui ? true,
+  withBundledSpamFilter ? false,
 }:
 let
-  rocksdb = rocksdb_11_8;
+  unwrapped = callPackage ./unwrapped.nix { inherit stalwartEnterprise; };
+  webui = callPackage ./webui.nix { };
+  spam-filter = callPackage ./spam-filter.nix { };
 in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "1.2.0";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "stalwartlabs";
-    repo = "stalwart";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-YZbnObGT94N31yQwEwERDeC0QoOOBs6oSxfbptRw1Zc=";
-  };
-
-  cargoHash = "sha256-2pMTJYkvmc3hryTv0N5aMD2VHiE52ZcCctJqZOC8uU8=";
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
+# a separate wrapper, so that an update of the web interface or the spam
+# filter rules does not rebuild stalwart
+symlinkJoin {
+  pname = lib.removeSuffix "-unwrapped" unwrapped.pname;
+  inherit (unwrapped) version;
 
-  nativeBuildInputs = [
-    pkg-config
-    rustPlatform.bindgenHook
-  ];
+  paths = [ unwrapped ];
 
-  buildInputs = [
-    aws-lc
-    bzip2
-    rust-jemalloc-sys-unprefixed
-    sqlite
-    zstd
-  ];
+  nativeBuildInputs = [ makeWrapper ];
 
-  # https://github.com/stalwartlabs/stalwart/blob/v1.2.0/.github/workflows/ci.yml#L360
-  buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "sqlite"
-    "postgres"
-    "mysql"
-    "rocks"
-    "foundationdb"
-    "s3"
-    "redis"
-    "keep"
-    "azure"
-    "nats"
-    "exchange"
-  ]
-  ++ lib.optionals stalwartEnterprise [ "enterprise" ];
+  postBuild = ''
+    wrapProgram $out/bin/stalwart \
+      ${lib.optionalString withBundledWebui "--set-default STALWART_WEBUI_URL file://${webui}/webui.zip"} \
+      ${lib.optionalString withBundledSpamFilter "--set-default STALWART_SPAM_FILTER_URL file://${spam-filter}/spam-filter-rules.json.gz"}
 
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
+    # start the wrapper, not the unwrapped binary
+    rm $out/lib/systemd/system/stalwart.service
+    substitute ${unwrapped.src}/resources/systemd/stalwart-mail.service $out/lib/systemd/system/stalwart.service \
       --replace-fail "__PATH__" "$out"
   '';
 
   passthru = {
-    inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
-    webui = callPackage ./webui.nix { };
-    spam-filter = callPackage ./spam-filter.nix { };
+    inherit unwrapped webui spam-filter;
+    inherit (unwrapped) rocksdb; # make used rocksdb version available (e.g., for backup scripts)
     # subpackages have distinct version numbers, so we can't use nix-update's `--subpackage`
     updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
+      (nix-update-script { attrPath = "stalwart_1.unwrapped"; })
       (nix-update-script { attrPath = "stalwart_1.webui"; })
       (nix-update-script { attrPath = "stalwart_1.spam-filter"; })
     ];
   };
 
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
+  inherit (unwrapped) meta;
+}
diff --git a/pkgs/by-name/st/stalwart_1/unwrapped.nix b/pkgs/by-name/st/stalwart_1/unwrapped.nix
new file mode 100644
index 000000000000..ef655cfeb7aa
--- /dev/null
+++ b/pkgs/by-name/st/stalwart_1/unwrapped.nix
@@ -0,0 +1,140 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  replaceVars,
+
+  aws-lc,
+  bzip2,
+  pkg-config,
+  rocksdb_11_8,
+  rust-jemalloc-sys-unprefixed,
+  sqlite,
+  zstd,
+
+  stalwartEnterprise ? false,
+}:
+let
+  rocksdb = rocksdb_11_8;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise") + "-unwrapped";
+  version = "1.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "stalwart";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YZbnObGT94N31yQwEwERDeC0QoOOBs6oSxfbptRw1Zc=";
+  };
+
+  cargoHash = "sha256-2pMTJYkvmc3hryTv0N5aMD2VHiE52ZcCctJqZOC8uU8=";
+
+  # read the URLs of the web interface and the spam filter rules from
+  # `STALWART_WEBUI_URL` and `STALWART_SPAM_FILTER_URL`
+  patches = [
+    (replaceVars ./env-urls.patch {
+      inherit (builtins) storeDir;
+    })
+  ];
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
+  ];
+
+  # https://github.com/stalwartlabs/stalwart/blob/v1.2.0/.github/workflows/ci.yml#L360
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "sqlite"
+    "postgres"
+    "mysql"
+    "rocks"
+    "foundationdb"
+    "s3"
+    "redis"
+    "keep"
+    "azure"
+    "nats"
+    "exchange"
+  ]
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
