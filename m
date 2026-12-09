From: "tylerstyle" <tylerstyle.de@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wyrmrss: init at 0.43.0
Date: Wed, 09 Dec 2026 19:30:59 +0000
Message-ID: <599991.patch.9de746814eaa@nixpkgs.nixlore.dev>
In-Reply-To: <599991@nixpkgs.nixlore.dev>
References: <599991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599991/commits/9de746814eaa378f93197e1a64d64727b378dd9e
X-GitHub-Login: tylerstyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Google Antigravity CLI Gemini 4 Neon - xHigh and Anthropics Claude 5.2 Fable - high
---
 pkgs/by-name/wy/wyrmrss/package.nix | 108 ++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/wy/wyrmrss/package.nix

diff --git a/pkgs/by-name/wy/wyrmrss/package.nix b/pkgs/by-name/wy/wyrmrss/package.nix
new file mode 100644
index 000000000000..6a9e623ae075
--- /dev/null
+++ b/pkgs/by-name/wy/wyrmrss/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpm_12,
+  pnpmConfigHook,
+  nodejs,
+  pkg-config,
+  postgresql,
+  aws-lc,
+  zstd,
+  cacert,
+  postgresqlTestHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  pnpm = pnpm_12;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wyrmrss";
+  version = "0.43.0";
+
+  src = fetchFromGitHub {
+    owner = "wyrmrss";
+    repo = "WyrmRSS";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J+6TR0fcSbeaBkzJCypk37qFtQonKilaM8rFBWa16j8=";
+  };
+
+  cargoHash = "sha256-GbMwkC7bvJ14jgFXbn8nnBHcRp/AGGIRZ9i0MAGHr6k=";
+
+  cargoBuildFlags = [
+    "--package"
+    "wyrm_server"
+  ];
+
+  pnpmRoot = "web";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pnpmRoot}";
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-CCEWWeV20na4Vz6anhnuQ8caF+mHso1ejkwOIeVSFV4=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    pnpmConfigHook
+    pnpm
+    nodejs
+  ];
+
+  buildInputs = [
+    postgresql.lib
+    aws-lc
+    zstd
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  preBuild = ''
+    (cd "$pnpmRoot" && pnpm run build)
+  '';
+
+  nativeCheckInputs = [
+    cacert
+    postgresql
+    postgresqlTestHook
+  ];
+
+  postgresqlTestSetupPost = ''
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+    export WYRM_DATABASE_CONNECTION="host=$PGHOST user=$PGUSER dbname=$PGDATABASE"
+    export WYRM_PUBLIC_URL="http://localhost:3001"
+  '';
+
+  postInstall = ''
+    mkdir -p "$out/share/wyrmrss"
+    cp -r "$pnpmRoot/dist" "$out/share/wyrmrss/web"
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)$"
+    ];
+  };
+
+  meta = {
+    description = "Self-hosted RSS reader and aggregator";
+    homepage = "https://wyrmrss.com/";
+    changelog = "https://github.com/wyrmrss/WyrmRSS/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      tylerstyle
+      kryoseu
+    ];
+    mainProgram = "wyrm-server";
+  };
+})
