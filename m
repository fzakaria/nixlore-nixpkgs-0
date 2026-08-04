From: "ElnuDev" <elnu@elnu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] traggo: init at 0.8.3
Date: Tue, 04 Aug 2026 20:31:40 +0000
Message-ID: <549281.patch.d20ff6503463@nixpkgs.nixlore.dev>
In-Reply-To: <549281@nixpkgs.nixlore.dev>
References: <549281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549281/commits/d20ff650346326283fe2cf699ff0482a80bd60a0
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5, claude-opus-5)
---
 pkgs/by-name/tr/traggo/gqlgen.nix  | 20 ++++++++
 pkgs/by-name/tr/traggo/package.nix | 75 ++++++++++++++++++++++++++++++
 pkgs/by-name/tr/traggo/ui.nix      | 57 +++++++++++++++++++++++
 3 files changed, 152 insertions(+)
 create mode 100644 pkgs/by-name/tr/traggo/gqlgen.nix
 create mode 100644 pkgs/by-name/tr/traggo/package.nix
 create mode 100644 pkgs/by-name/tr/traggo/ui.nix

diff --git a/pkgs/by-name/tr/traggo/gqlgen.nix b/pkgs/by-name/tr/traggo/gqlgen.nix
new file mode 100644
index 000000000000..13eb255e19f2
--- /dev/null
+++ b/pkgs/by-name/tr/traggo/gqlgen.nix
@@ -0,0 +1,20 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gqlgen";
+  version = "0.17.85";
+
+  src = fetchFromGitHub {
+    owner = "99designs";
+    repo = "gqlgen";
+    tag = "v${version}";
+    hash = "sha256-U2qbOjWUE1MfrMJTVaB59Osax8B6CKMlk6uqGioVgBk=";
+  };
+
+  vendorHash = "sha256-9rBdr1fP5LKioz2c6lAZEdcDnG2JL2CO1VXK5+MwGEs=";
+  subPackages = [ "." ];
+  doCheck = false;
+}
diff --git a/pkgs/by-name/tr/traggo/package.nix b/pkgs/by-name/tr/traggo/package.nix
new file mode 100644
index 000000000000..cddbf38f1f08
--- /dev/null
+++ b/pkgs/by-name/tr/traggo/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  callPackage,
+  nixosTests,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "traggo";
+  version = "0.8.3";
+
+  src = fetchFromGitHub {
+    owner = "traggo";
+    repo = "server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TMYTlcimcT1bg0frxCHDVbtrF3nbJKpqOiBfdrzjtNc=";
+  };
+
+  # The default `go mod vendor` step loads packages, which fails because
+  # generated/gql* doesn't exist until gqlgen has run. proxyVendor only
+  # reads go.mod/go.sum, so it doesn't have that problem.
+  proxyVendor = true;
+  vendorHash = "sha256-3R8GXr1AoaU7QE3/hQ+VLGoXEmfIs5CkraVqo9Numt0=";
+
+  nativeBuildInputs = [ (callPackage ./gqlgen.nix { }) ];
+
+  preBuild = ''
+    mkdir -p ui/build
+    cp -r ${finalAttrs.passthru.ui}/. ui/build/
+
+    # gqlgen.yml has no trailing newline, and defaults to running
+    # `go mod tidy`, which needs network access.
+    printf '\nskip_mod_tidy: true\n' >> gqlgen.yml
+    gqlgen generate
+  '';
+
+  # Development helper that seeds a database with random data.
+  excludedPackages = [ "hack/datagen" ];
+
+  tags = [
+    "netgo"
+    "osusergo"
+    "sqlite_omit_load_extension"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.BuildMode=prod"
+    "-X main.BuildVersion=${finalAttrs.version}"
+  ];
+
+  # The Go module is named `server`; upstream ships the binary as `traggo`.
+  postInstall = ''
+    mv $out/bin/server $out/bin/traggo
+  '';
+
+  passthru = {
+    ui = callPackage ./ui.nix { inherit (finalAttrs) src version; };
+    tests.traggo = nixosTests.traggo;
+  };
+
+  meta = {
+    description = "Self-hosted, tag-based time tracking";
+    homepage = "https://traggo.net";
+    changelog = "https://github.com/traggo/server/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ elnudev ];
+    mainProgram = "traggo";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/tr/traggo/ui.nix b/pkgs/by-name/tr/traggo/ui.nix
new file mode 100644
index 000000000000..c8a53080d64e
--- /dev/null
+++ b/pkgs/by-name/tr/traggo/ui.nix
@@ -0,0 +1,57 @@
+{
+  src,
+  version,
+  lib,
+  stdenv,
+  nodejs,
+  yarn,
+  yarnConfigHook,
+  yarnBuildHook,
+  fetchYarnDeps,
+}:
+
+stdenv.mkDerivation {
+  pname = "traggo-ui";
+  inherit version;
+
+  src = "${src}/ui";
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${src}/ui/yarn.lock";
+    hash = "sha256-BDQ7MgRWBRQQfjS5UCW3KJ0kJrkn4g9o4mU0ZH+vhX0=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    yarn
+    yarnConfigHook
+    yarnBuildHook
+  ];
+
+  env = {
+    # react-scripts 3 runs on webpack 4, which hashes with MD4, rejected by
+    # OpenSSL 3. Same workaround as upstream CI.
+    NODE_OPTIONS = "--openssl-legacy-provider";
+    APOLLO_TELEMETRY_DISABLED = "1";
+  };
+
+  # src/gql/__generated__ is gitignored, so codegen has to run here. It reads
+  # the schema from ../schema.graphql relative to ui/.
+  preBuild = ''
+    cp ${src}/schema.graphql ../schema.graphql
+    yarn --offline generate
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    cp -r build $out
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Web UI for traggo";
+    homepage = "https://traggo.net";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ elnudev ];
+  };
+}
