From: "3w36zj6" <52315048+3w36zj6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] textlint-plugin-html: init at 1.0.1
Date: Tue, 05 May 2026 08:26:20 +0000
Message-ID: <516778.patch.672e359df022@nixpkgs.nixlore.dev>
In-Reply-To: <516778@nixpkgs.nixlore.dev>
References: <516778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516778/commits/672e359df02284855808459186794308cbaa7e5b
X-GitHub-Login: 3w36zj6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/textlint-plugin-html/package.nix       | 84 +++++++++++++++++++
 .../by-name/te/textlint-plugin-html/test.html |  6 ++
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/te/textlint-plugin-html/package.nix
 create mode 100644 pkgs/by-name/te/textlint-plugin-html/test.html

diff --git a/pkgs/by-name/te/textlint-plugin-html/package.nix b/pkgs/by-name/te/textlint-plugin-html/package.nix
new file mode 100644
index 000000000000..9816b5d271c4
--- /dev/null
+++ b/pkgs/by-name/te/textlint-plugin-html/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  fixup-yarn-lock,
+  nodejs,
+  yarn,
+  textlint,
+  textlint-plugin-html,
+  textlint-rule-max-comma,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "textlint-plugin-html";
+  version = "1.0.1";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "textlint";
+    repo = "textlint-plugin-html";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/G1broo4QJHYoBXUHZzK8DLDxKFHpHVWDmkEExkFEPk=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-poZsWLtMH6Gy3tcWLhuv5c65AU0KVoMJD62m5r+ZLu4=";
+  };
+
+  nativeBuildInputs = [
+    fixup-yarn-lock
+    nodejs
+    yarn
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export HOME=$(mktemp -d)
+    yarn config --offline set yarn-offline-mirror "$offlineCache"
+    fixup-yarn-lock yarn.lock
+    yarn --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive install
+    patchShebangs node_modules
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --offline build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    yarn --offline --production install
+    rm -rf test
+    mkdir -p $out/lib/node_modules/textlint-plugin-html
+    cp -r . $out/lib/node_modules/textlint-plugin-html/
+
+    runHook postInstall
+  '';
+
+  passthru.tests = textlint.testPackages {
+    inherit (textlint-plugin-html) pname;
+    rule = textlint-rule-max-comma;
+    plugin = textlint-plugin-html;
+    testFile = ./test.html;
+  };
+
+  meta = {
+    description = "Add HTML support for textlint";
+    homepage = "https://github.com/textlint/textlint-plugin-html";
+    changelog = "https://github.com/textlint/textlint-plugin-html/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ _3w36zj6 ];
+    platforms = textlint.meta.platforms;
+  };
+})
diff --git a/pkgs/by-name/te/textlint-plugin-html/test.html b/pkgs/by-name/te/textlint-plugin-html/test.html
new file mode 100644
index 000000000000..a86f9b0518b0
--- /dev/null
+++ b/pkgs/by-name/te/textlint-plugin-html/test.html
@@ -0,0 +1,6 @@
+<!doctype html>
+<html lang="en">
+  <body>
+    <p>Nix, is a tool, that takes a unique approach to package management and system configuration, Learn how to make reproducible, declarative, and reliable systems.</p>
+  </body>
+</html>
