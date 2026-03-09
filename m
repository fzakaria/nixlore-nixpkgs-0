From: "Everett" <everettjf@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microclaw: init at 0.9.0
Date: Mon, 09 Mar 2026 07:00:11 +0000
Message-ID: <498144.patch.e3a731018e9f@nixpkgs.nixlore.dev>
In-Reply-To: <498144@nixpkgs.nixlore.dev>
References: <498144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498144/commits/e3a731018e9f31dd4d16c88f892fb8ffca691ddc
X-GitHub-Login: everettjf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/microclaw/microclaw/releases/tag/v0.9.0
Assisted-by: Claude Code:claude-fable-5-1
Assisted-by: Claude Code:claude-opus-5-5
---
 maintainers/maintainer-list.nix       |  5 ++
 pkgs/by-name/mi/microclaw/package.nix | 86 +++++++++++++++++++++++++++
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/mi/microclaw/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 561a615830e3..40ffd85878d7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8981,6 +8981,11 @@
     githubId = 2512008;
     name = "Even Brenden";
   };
+  everettjf = {
+    github = "everettjf";
+    githubId = 1665109;
+    name = "Everett Jia";
+  };
   evey = {
     email = "nix@lubdub.nl";
     github = "lub-dub";
diff --git a/pkgs/by-name/mi/microclaw/package.nix b/pkgs/by-name/mi/microclaw/package.nix
new file mode 100644
index 000000000000..7f2485e96921
--- /dev/null
+++ b/pkgs/by-name/mi/microclaw/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "microclaw";
+  version = "0.9.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "microclaw";
+    repo = "microclaw";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hFk9J7dtReUD9e/ZDgMLOzCPLZFdIoZXHRH/JPEtsN8=";
+  };
+
+  # The workspace lockfile pins Git revisions of GPUI/Zed crates used by the
+  # optional desktop app. fetchCargoVendor vendors them behind this one hash.
+  cargoHash = "sha256-IA4/7pE4bJed4SnNcG4mli1CgaSOa03+8yINa9ffwWo=";
+
+  # Only the server binary is packaged; skip the GPUI desktop crates.
+  cargoBuildFlags = [
+    "--package"
+    "microclaw"
+  ];
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    src = "${finalAttrs.src}/web";
+    hash = "sha256-4FxmBQnr9YlU/zjE3U1bBYwMtNdB/0ElEqGUoNCSt8k=";
+  };
+  npmRoot = "web";
+
+  nativeBuildInputs = [
+    pkg-config
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  # rusqlite and sqlite-vec compile their bundled SQLite; only OpenSSL is linked.
+  buildInputs = [ openssl ];
+
+  buildFeatures = lib.optionals stdenv.hostPlatform.isLinux [
+    "journald"
+    "sqlite-vec"
+  ];
+
+  # build.rs embeds web/dist into the binary. Build the bundle from the
+  # offline npm cache first and stop build.rs from running npm on its own.
+  preBuild = ''
+    npm --prefix web run build
+  '';
+  env.MICROCLAW_SKIP_WEB_BUILD = "1";
+
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+  checkFlags = [
+    # Resolves api.openai.com through DNS; the build sandbox has no network.
+    "--skip=media_client_accepts_public_https"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Multi-channel agent runtime for Telegram, Discord, Slack, Feishu, and Web";
+    homepage = "https://github.com/microclaw/microclaw";
+    changelog = "https://github.com/microclaw/microclaw/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "microclaw";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ everettjf ];
+  };
+})
