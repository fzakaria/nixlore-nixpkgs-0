From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] prettier-plugin-php: init at 0.24.0
Date: Sun, 14 Sep 2025 16:36:26 +0000
Message-ID: <442943.patch.d99f303cb27c@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943/commits/d99f303cb27cfbfc40d0544245c429e3588dfd42
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/plugins/default.nix  | 23 +++++++++
 .../plugins/prettier/plugin-php/default.nix   | 49 +++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/pr/prettier/plugins/default.nix
 create mode 100644 pkgs/by-name/pr/prettier/plugins/prettier/plugin-php/default.nix

diff --git a/pkgs/by-name/pr/prettier/plugins/default.nix b/pkgs/by-name/pr/prettier/plugins/default.nix
new file mode 100644
index 000000000000..382f050f67fe
--- /dev/null
+++ b/pkgs/by-name/pr/prettier/plugins/default.nix
@@ -0,0 +1,23 @@
+{
+  fetchFromGitHub,
+  fetchYarnDeps,
+  nodejs,
+  stdenv,
+  yarnBuildHook,
+  yarnConfigHook,
+  yarnInstallHook,
+  ...
+}:
+{
+  prettier-plugin-php = import ./prettier/plugin-php {
+    inherit
+      fetchFromGitHub
+      fetchYarnDeps
+      nodejs
+      stdenv
+      yarnBuildHook
+      yarnConfigHook
+      yarnInstallHook
+      ;
+  };
+}
diff --git a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-php/default.nix b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-php/default.nix
new file mode 100644
index 000000000000..a8cc5fab879e
--- /dev/null
+++ b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-php/default.nix
@@ -0,0 +1,49 @@
+{
+  fetchFromGitHub,
+  fetchYarnDeps,
+  nodejs,
+  stdenv,
+  yarnBuildHook,
+  yarnConfigHook,
+  yarnInstallHook,
+  ...
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prettier-plugin-php";
+  packageName = "@prettier/plugin-php";
+  version = "0.24.0";
+
+  src = fetchFromGitHub {
+    owner = "prettier";
+    repo = "plugin-php";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u7cBqZI67/QTBp8YpLOgtZUZt/aJxknjGyT4OSTVZNM=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-Q8M4Mh0wQNmDkxtUr5bwyRiuFQTyGSGgkOVWhIien4s=";
+  };
+
+  yarnKeepDevDeps = true;
+
+  # buildPhase = ''
+  #   runHook preBuild
+  #   yarn --offline build
+  #   runHook postBuild
+  # '';
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    nodejs
+  ];
+
+  meta = {
+    description = "Prettier PHP Plugin";
+    homepage = "https://github.com/prettier/prettier-php#readme";
+    license = "MIT";
+  };
+})
