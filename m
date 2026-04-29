From: "Ryota Ikezawa" <pavegy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textlint-rule-preset-ai-writing: init at 1.6.3
Date: Wed, 29 Apr 2026 04:58:54 +0000
Message-ID: <514644.patch.63922aa90ee9@nixpkgs.nixlore.dev>
In-Reply-To: <514644@nixpkgs.nixlore.dev>
References: <514644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514644/commits/63922aa90ee9882aefa5da933697deb63bb56db4
X-GitHub-Login: paveg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A textlint preset that detects AI-style writing patterns in Japanese text,
encouraging more natural expression. Wired into the textlint passthru tests
and added paveg as maintainer.
---
 maintainers/maintainer-list.nix               |  6 ++
 .../package.nix                               | 60 +++++++++++++++++++
 .../textlint-rule-preset-ai-writing/test.md   |  1 +
 pkgs/by-name/te/textlint/package.nix          |  2 +
 4 files changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/te/textlint-rule-preset-ai-writing/package.nix
 create mode 100644 pkgs/by-name/te/textlint-rule-preset-ai-writing/test.md

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 70f027e819dd..fa01c7f182ef 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21015,6 +21015,12 @@
     name = "Michael Bergmeister";
     githubId = 53442728;
   };
+  paveg = {
+    email = "pavegy@gmail.com";
+    github = "paveg";
+    githubId = 12677991;
+    name = "Ryota Ikezawa";
+  };
   pawelchcki = {
     email = "pawel.chcki@gmail.com";
     github = "pawelchcki";
diff --git a/pkgs/by-name/te/textlint-rule-preset-ai-writing/package.nix b/pkgs/by-name/te/textlint-rule-preset-ai-writing/package.nix
new file mode 100644
index 000000000000..4addf8d09960
--- /dev/null
+++ b/pkgs/by-name/te/textlint-rule-preset-ai-writing/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  npm-lockfile-fix,
+  textlint,
+  textlint-rule-preset-ai-writing,
+}:
+
+buildNpmPackage rec {
+  pname = "textlint-rule-preset-ai-writing";
+  version = "1.6.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "textlint-ja";
+    repo = "textlint-rule-preset-ai-writing";
+    tag = "v${version}";
+    hash = "sha256-vRGmF1H8VFoX2TPlj6miNH73FuCxxmDSUc+2zdd4al0=";
+    # Upstream lockfile is missing `resolved` URLs for hundreds of packages,
+    # which breaks the offline npm cache. Re-resolve them at fetch time.
+    postFetch = ''
+      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+    '';
+  };
+
+  npmDepsHash = "sha256-K4Iq1YE4unR/3uuuZFUFXI6xzCN0ngeb1FNOLKPqdlk=";
+
+  # The upstream `prepare` script runs `git config`, which fails in the
+  # sandbox.
+  npmFlags = [ "--ignore-scripts" ];
+
+  # Upstream npm name is scoped (@textlint-ja/...), but textlint's resolver
+  # via testPackages looks up the unscoped name. Install under the unscoped
+  # path so `textlint --preset ai-writing` resolves it.
+  dontNpmInstall = true;
+  installPhase = ''
+    runHook preInstall
+
+    npm prune --omit=dev --ignore-scripts
+    mkdir -p $out/lib/node_modules/textlint-rule-preset-ai-writing
+    cp -r . $out/lib/node_modules/textlint-rule-preset-ai-writing
+
+    runHook postInstall
+  '';
+
+  passthru.tests = textlint.testPackages {
+    rule = textlint-rule-preset-ai-writing;
+    testFile = ./test.md;
+  };
+
+  meta = {
+    description = "Textlint preset that detects AI-style Japanese writing patterns";
+    homepage = "https://github.com/textlint-ja/textlint-rule-preset-ai-writing";
+    changelog = "https://github.com/textlint-ja/textlint-rule-preset-ai-writing/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ paveg ];
+  };
+}
diff --git a/pkgs/by-name/te/textlint-rule-preset-ai-writing/test.md b/pkgs/by-name/te/textlint-rule-preset-ai-writing/test.md
new file mode 100644
index 000000000000..1e5192f4edab
--- /dev/null
+++ b/pkgs/by-name/te/textlint-rule-preset-ai-writing/test.md
@@ -0,0 +1 @@
+これは革命的な機能です。
diff --git a/pkgs/by-name/te/textlint/package.nix b/pkgs/by-name/te/textlint/package.nix
index ddb43b9e6b20..943f8c18caa5 100644
--- a/pkgs/by-name/te/textlint/package.nix
+++ b/pkgs/by-name/te/textlint/package.nix
@@ -19,6 +19,7 @@
   textlint-rule-max-comma,
   textlint-rule-no-start-duplicated-conjunction,
   textlint-rule-period-in-list-item,
+  textlint-rule-preset-ai-writing,
   textlint-rule-preset-ja-spacing,
   textlint-rule-preset-ja-technical-writing,
   textlint-rule-prh,
@@ -157,6 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
         textlint-rule-max-comma
         textlint-rule-no-start-duplicated-conjunction
         textlint-rule-period-in-list-item
+        textlint-rule-preset-ai-writing
         textlint-rule-preset-ja-spacing
         textlint-rule-preset-ja-technical-writing
         textlint-rule-prh
