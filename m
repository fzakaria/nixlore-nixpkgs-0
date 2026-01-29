From: "takeokunn" <bararararatty@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textlint-rule-preset-japanese: init at 10.0.4
Date: Thu, 29 Jan 2026 20:14:38 +0000
Message-ID: <485125.patch.587191442a3a@nixpkgs.nixlore.dev>
In-Reply-To: <485125@nixpkgs.nixlore.dev>
References: <485125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485125/commits/587191442a3aa651b7a2d1ab6e1f929f3d808622
X-GitHub-Login: takeokunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../textlint-rule-preset-japanese/package.nix | 73 +++++++++++++++++++
 .../te/textlint-rule-preset-japanese/test.md  |  1 +
 pkgs/by-name/te/textlint/package.nix          |  2 +
 3 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/te/textlint-rule-preset-japanese/package.nix
 create mode 100644 pkgs/by-name/te/textlint-rule-preset-japanese/test.md

diff --git a/pkgs/by-name/te/textlint-rule-preset-japanese/package.nix b/pkgs/by-name/te/textlint-rule-preset-japanese/package.nix
new file mode 100644
index 000000000000..ee3657fc5eda
--- /dev/null
+++ b/pkgs/by-name/te/textlint-rule-preset-japanese/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  nodejs,
+  yarnBuildHook,
+  yarnConfigHook,
+  textlint,
+  textlint-rule-preset-japanese,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "textlint-rule-preset-japanese";
+  version = "10.0.4";
+
+  src = fetchFromGitHub {
+    owner = "textlint-ja";
+    repo = "textlint-rule-preset-japanese";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i7DVkSLGEVk+asTS2obNtW0OtZq8vPXkwC0JeEsGlh8=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-mFZLBtG3Y/etLGf+dhyPbhxlQnoMhV845AKhaRu8iqk=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    yarnBuildHook
+    yarnConfigHook
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    yarn install \
+      --force \
+      --frozen-lockfile \
+      --ignore-engines \
+      --ignore-platform \
+      --ignore-scripts \
+      --no-progress \
+      --non-interactive \
+      --offline \
+      --production=true
+
+    mkdir -p $out/lib/node_modules/textlint-rule-preset-japanese
+    cp -r . $out/lib/node_modules/textlint-rule-preset-japanese
+
+    runHook postInstall
+  '';
+
+  passthru.tests = textlint.testPackages {
+    rule = textlint-rule-preset-japanese;
+    testFile = ./test.md;
+  };
+
+  meta = {
+    description = "textlint rule preset for Japanese";
+    homepage = "https://github.com/textlint-ja/textlint-rule-preset-japanese";
+    changelog = "https://github.com/textlint-ja/textlint-rule-preset-japanese/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      natsukium
+      takeokunn
+    ];
+    platforms = textlint.meta.platforms;
+  };
+})
diff --git a/pkgs/by-name/te/textlint-rule-preset-japanese/test.md b/pkgs/by-name/te/textlint-rule-preset-japanese/test.md
new file mode 100644
index 000000000000..cd852dcb8d8b
--- /dev/null
+++ b/pkgs/by-name/te/textlint-rule-preset-japanese/test.md
@@ -0,0 +1 @@
+私は夕方は時間が取れます。
diff --git a/pkgs/by-name/te/textlint/package.nix b/pkgs/by-name/te/textlint/package.nix
index 279c11080103..ee4cf3736bb1 100644
--- a/pkgs/by-name/te/textlint/package.nix
+++ b/pkgs/by-name/te/textlint/package.nix
@@ -21,6 +21,7 @@
   textlint-rule-period-in-list-item,
   textlint-rule-preset-ja-spacing,
   textlint-rule-preset-ja-technical-writing,
+  textlint-rule-preset-japanese,
   textlint-rule-prh,
   textlint-rule-stop-words,
   textlint-rule-terminology,
@@ -159,6 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
         textlint-rule-period-in-list-item
         textlint-rule-preset-ja-spacing
         textlint-rule-preset-ja-technical-writing
+        textlint-rule-preset-japanese
         textlint-rule-prh
         textlint-rule-stop-words
         textlint-rule-terminology
