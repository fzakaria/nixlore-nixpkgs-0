From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] word-snatchers-cli: init at 4.3.0
Date: Fri, 15 Aug 2025 02:58:29 +0000
Message-ID: <433876.patch.20e03ac84e5d@nixpkgs.nixlore.dev>
In-Reply-To: <433876@nixpkgs.nixlore.dev>
References: <433876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433876/commits/20e03ac84e5dd0e55a1053eb9f7e42584fe5975c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/wo/word-snatchers-cli/package.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/wo/word-snatchers-cli/package.nix

diff --git a/pkgs/by-name/wo/word-snatchers-cli/package.nix b/pkgs/by-name/wo/word-snatchers-cli/package.nix
new file mode 100644
index 000000000000..194a99e24462
--- /dev/null
+++ b/pkgs/by-name/wo/word-snatchers-cli/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "word-snatchers-cli";
+  version = "4.3.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "akgondber";
+    repo = "word-snatchers-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aZWtyKFMYsN9V/ihNfCBEv8K7tfdD+Ipp/ftiWOw2IE=";
+  };
+
+  npmDepsHash = "sha256-h67H78p3ASZY1r70xyG7jBhBbER6r2WnVgP17Wkay+g=";
+
+  # cli.js still hard-codes 4.1.0 as the version string
+  postPatch = ''
+    substituteInPlace cli.js \
+      --replace-fail 'cli.version("4.1.0")' 'cli.version("${finalAttrs.version}")'
+  '';
+
+  dontNpmBuild = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Console game of unscrambling letters to spell a word that fits a given definition";
+    homepage = "https://github.com/akgondber/word-snatchers-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "word-snatchers-cli";
+  };
+})
