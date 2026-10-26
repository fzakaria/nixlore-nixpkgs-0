From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-migrate: init at 1.0.7
Date: Mon, 26 Oct 2026 17:55:33 +0000
Message-ID: <579319.patch.beb1444b3714@nixpkgs.nixlore.dev>
In-Reply-To: <579319@nixpkgs.nixlore.dev>
References: <579319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579319/commits/beb1444b371474dfb3493131746dec5c6a810b56
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool used to migrate from 0.16.27 to 1.0.0 of stalwart collaboration
server

* changelog: https://github.com/stalwartlabs/stalwart-migrate/releases/tag/v1.0.7
* keep consistent with how `stalwart` is packaged in nix, offer `oss` as
  default while leaving the option to enable additional build features
  as needed
* fdb variant tests fail due to fdb c library <=7.4.0 [1]. Revisit as part of #585801

[1] https://github.com/NixOS/nixpkgs/blob/ef29d286a197fc684a9ed4da6965632e3d1cbd01/pkgs/by-name/fo/foundationdb/package.nix#L37
---
 .../stalwart-migrate-enterprise/package.nix   |   4 +
 pkgs/by-name/st/stalwart-migrate/package.nix  | 116 ++++++++++++++++++
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/st/stalwart-migrate-enterprise/package.nix
 create mode 100644 pkgs/by-name/st/stalwart-migrate/package.nix

diff --git a/pkgs/by-name/st/stalwart-migrate-enterprise/package.nix b/pkgs/by-name/st/stalwart-migrate-enterprise/package.nix
new file mode 100644
index 000000000000..8debf1bff999
--- /dev/null
+++ b/pkgs/by-name/st/stalwart-migrate-enterprise/package.nix
@@ -0,0 +1,4 @@
+{
+  stalwart-migrate,
+}:
+stalwart-migrate.override { withEnterprise = true; }
diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
new file mode 100644
index 000000000000..dcacf8c0bac9
--- /dev/null
+++ b/pkgs/by-name/st/stalwart-migrate/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+
+  aws-lc,
+  pkg-config,
+  stalwart-migrate,
+  cacert,
+  sqlite,
+  zstd,
+
+  withEnterprise ? false,
+  withTests ? false,
+}:
+let
+  variant = lib.optionalString withEnterprise "enterprise";
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "stalwart-migrate" + lib.optionalString withEnterprise "-${variant}";
+  version = "1.0.7";
+
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "stalwart-migrate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0K4nlQEPocrl612JN8T5nyDU9ddAG4X8J7D6vcU52dk=";
+  };
+
+  cargoHash = "sha256-AUws5yo7GqC0G7UHgylClVlcgbzC4JPXkqI0KmghHiI=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  env = {
+    STRESS_SEEDS = 5;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    aws-lc
+    sqlite
+    zstd
+  ];
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "rocks"
+    "sqlite"
+    "postgres"
+    "mysql"
+    "s3"
+    "azure"
+    "redis"
+  ]
+  ++ lib.optionals withEnterprise [ "enterprise" ];
+
+  cargoBuildFlags = [
+    "-p"
+    "migrate"
+  ];
+
+  doCheck = withTests;
+
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  passthru = {
+    tests = {
+      "build-with-tests" = stalwart-migrate.override {
+        inherit withEnterprise;
+        withTests = true;
+      };
+    };
+  };
+
+  meta = {
+    description =
+      "Tool to assist with migration from v0.16.27 to v1"
+      + lib.optionalString (variant != "") " (${variant})";
+
+    longDescription = ''
+      `stalwart-migrate` moves the data of a Stalwart Mail and Collaboration Server v0.16.27 deployment
+      to Stalwart v1, and can move it back again if the upgrade has to be reverted.
+
+      `${if variant == "" then "oss" else variant}` variant is built with the following features:
+    ''
+    + lib.strings.concatMapStrings (feat: "* " + feat + "\n") finalAttrs.buildFeatures;
+    homepage = "https://github.com/stalwartlabs/stalwart-migrate";
+    changelog = "https://github.com/stalwartlabs/stalwart-migrate/releases/tag/${finalAttrs.src.tag}";
+    license = [
+      lib.licenses.agpl3Only
+    ]
+    ++ lib.optionals withEnterprise [
+      lib.licenses.stalwart
+    ];
+    mainProgram = "stalwart-migrate";
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
+  };
+})
