From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-azure-login: remove
Date: Thu, 08 Oct 2026 13:27:54 +0000
Message-ID: <571727.patch.f407af369119@nixpkgs.nixlore.dev>
In-Reply-To: <571727@nixpkgs.nixlore.dev>
References: <571727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571727/commits/f407af369119e8ae3bdf6e5234814e6a65dd2a7a
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [repo](https://github.com/aws-azure-login/aws-azure-login) has not
been changed for over a year, and the last release was three years ago.
---
 pkgs/by-name/aw/aws-azure-login/package.nix | 83 ---------------------
 pkgs/by-name/aw/aws-azure-login/tests.nix   | 26 -------
 pkgs/top-level/aliases.nix                  |  1 +
 3 files changed, 1 insertion(+), 109 deletions(-)
 delete mode 100644 pkgs/by-name/aw/aws-azure-login/package.nix
 delete mode 100644 pkgs/by-name/aw/aws-azure-login/tests.nix

diff --git a/pkgs/by-name/aw/aws-azure-login/package.nix b/pkgs/by-name/aw/aws-azure-login/package.nix
deleted file mode 100644
index 86ff83af091a..000000000000
--- a/pkgs/by-name/aw/aws-azure-login/package.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  callPackage,
-  stdenv,
-  chromium,
-  fetchFromGitHub,
-  fetchYarnDeps,
-  makeWrapper,
-  nodejs,
-  fixup-yarn-lock,
-  yarn,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "aws-azure-login";
-  version = "3.6.1";
-
-  src = fetchFromGitHub {
-    owner = "aws-azure-login";
-    repo = "aws-azure-login";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-PvPnqaKD98h3dCjEOwF+Uc86xCJzn2b9XNHHn13h/2Y=";
-  };
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-SXQPRzF6b1FJl5HkyXNm3kGoNSDXux+0RYXBX93mOts=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    nodejs
-    fixup-yarn-lock
-    yarn
-  ];
-
-  configurePhase = ''
-    runHook preConfigure
-
-    export HOME=$(mktemp -d)
-    yarn config --offline set yarn-offline-mirror "$offlineCache"
-    fixup-yarn-lock yarn.lock
-    yarn --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive install
-    patchShebangs node_modules
-
-    runHook postConfigure
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    yarn --offline build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    yarn --offline --production install
-
-    mkdir -p "$out/lib/node_modules/aws-azure-login"
-    cp -r . "$out/lib/node_modules/aws-azure-login"
-
-    makeWrapper "${nodejs}/bin/node" "$out/bin/aws-azure-login" \
-      --add-flags "$out/lib/node_modules/aws-azure-login/lib/index.js" \
-      --set PUPPETEER_EXECUTABLE_PATH "${lib.getExe chromium}"
-
-    runHook postInstall
-  '';
-
-  passthru.tests.aws-azure-login = callPackage ./tests.nix {
-    package = finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "Use Azure AD SSO to log into the AWS via CLI";
-    homepage = "https://github.com/aws-azure-login/aws-azure-login";
-    license = lib.licenses.mit;
-    mainProgram = "aws-azure-login";
-    maintainers = with lib.maintainers; [ l0b0 ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/aw/aws-azure-login/tests.nix b/pkgs/by-name/aw/aws-azure-login/tests.nix
deleted file mode 100644
index f4bad22b9739..000000000000
--- a/pkgs/by-name/aw/aws-azure-login/tests.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  runCommand,
-  package,
-}:
-runCommand "${package.pname}-tests"
-  {
-    HOME = "/tmp/home";
-  }
-  ''
-    mkdir -p "''${HOME}/.aws"
-    cat > "''${HOME}/.aws/config" <<'EOF'
-    [profile my-profile]
-    azure_tenant_id=3f03e308-ada1-45f7-9cc3-ab777eaba2d3
-    azure_app_id_uri=4fbf61f5-7302-42e5-9585-b18ad0e4649d
-    azure_default_username=user@example.org
-    azure_default_role_arn=
-    azure_default_duration_hours=1
-    azure_default_remember_me=false
-    EOF
-
-    ! ${lib.getExe package} --profile=my-profile 2> stderr
-    [[ "$(cat stderr)" == 'Unable to recognize page state! A screenshot has been dumped to aws-azure-login-unrecognized-state.png. If this problem persists, try running with --mode=gui or --mode=debug' ]]
-
-    touch $out
-  ''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1d272a3d725b..4b9eb099cb46 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -378,6 +378,7 @@ mapAliases {
   avr-sim = throw "'avr-sim' has been removed as it was broken and unmaintained. Possible alternatives are 'simavr', SimulAVR and AVRStudio."; # Added 2025-05-31
   awesome-4-0 = throw "'awesome-4-0' has been renamed to/replaced by 'awesome'"; # Converted to throw 2025-10-27
   awf = throw "'awf' has been removed as the upstream project was archived in 2021"; # Added 2025-10-03
+  aws-azure-login = throw "'aws-azure-login' has been removed, as it has been unmaintained since September 2025"; # Added 2026-10-08
   aws-shell = throw "'aws-shell' has been removed because it is unmaintained upstream"; # Added 2026-01-18
   aws_mturk_clt = throw "'aws_mturk_clt' has been removed due to being unmaintained upstream. Use 'awscli' with 'mturk' subcommands instead."; # Added 2026-01-19
   axmldec = throw "'axmldec' has been removed as it was broken and unmaintained for 8 years"; # Added 2025-05-17
