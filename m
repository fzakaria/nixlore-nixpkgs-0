From: "airRnot1106" <62370527+airRnot1106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textlint-rule-preset-ai-words-ja: init at 1.2.1
Date: Sat, 19 Sep 2026 08:56:48 +0000
Message-ID: <564844.patch.da67fd6f4597@nixpkgs.nixlore.dev>
In-Reply-To: <564844@nixpkgs.nixlore.dev>
References: <564844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564844/commits/da67fd6f4597ac2fc0e8e18b28bd184a028fa2c2
X-GitHub-Login: airRnot1106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 74 +++++++++++++++++++
 .../textlint-rule-preset-ai-words-ja/test.md  |  1 +
 pkgs/by-name/te/textlint/package.nix          |  2 +
 3 files changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix
 create mode 100644 pkgs/by-name/te/textlint-rule-preset-ai-words-ja/test.md

diff --git a/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix b/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix
new file mode 100644
index 000000000000..2b35e5c439cb
--- /dev/null
+++ b/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_10,
+  nodejs,
+  textlint,
+  textlint-rule-preset-ai-words-ja,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "textlint-rule-preset-ai-words-ja";
+  version = "1.2.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "p1ass";
+    repo = "textlint-rule-preset-ai-words-ja";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0QgNPVyheFdPLCLq6JJy5AFIJ5txr1TOvzJ2VFC2C0I=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 4;
+    hash = "sha256-azyV6f7aha1dS0bTTNU5rwzKxRpYaARNVDVJKbMA2sM=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm_10
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    pnpm install --offline --frozen-lockfile --ignore-scripts --prod
+    mkdir -p $out/lib/node_modules/textlint-rule-preset-ai-words-ja
+    cp -r lib node_modules package.json $out/lib/node_modules/textlint-rule-preset-ai-words-ja
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests = textlint.testPackages {
+      rule = textlint-rule-preset-ai-words-ja;
+      testFile = ./test.md;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Textlint preset that detects words and phrases commonly found in AI-generated Japanese";
+    homepage = "https://github.com/p1ass/textlint-rule-preset-ai-words-ja";
+    changelog = "https://github.com/p1ass/textlint-rule-preset-ai-words-ja/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ airrnot ];
+    platforms = textlint.meta.platforms;
+  };
+})
diff --git a/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/test.md b/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/test.md
new file mode 100644
index 000000000000..b1a82d2e59a0
--- /dev/null
+++ b/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/test.md
@@ -0,0 +1 @@
+変更した瞬間、静かに壊れます。
diff --git a/pkgs/by-name/te/textlint/package.nix b/pkgs/by-name/te/textlint/package.nix
index 5d18f749d5b4..5978ed07c317 100644
--- a/pkgs/by-name/te/textlint/package.nix
+++ b/pkgs/by-name/te/textlint/package.nix
@@ -19,6 +19,7 @@
   textlint-rule-max-comma,
   textlint-rule-no-start-duplicated-conjunction,
   textlint-rule-period-in-list-item,
+  textlint-rule-preset-ai-words-ja,
   textlint-rule-preset-ja-spacing,
   textlint-rule-preset-ja-technical-writing,
   textlint-rule-prh,
@@ -157,6 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
         textlint-rule-max-comma
         textlint-rule-no-start-duplicated-conjunction
         textlint-rule-period-in-list-item
+        textlint-rule-preset-ai-words-ja
         textlint-rule-preset-ja-spacing
         textlint-rule-preset-ja-technical-writing
         textlint-rule-prh
