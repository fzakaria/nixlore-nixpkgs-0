From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.hindsight-api: init at 0.8.4
Date: Wed, 22 Jul 2026 16:34:29 +0000
Message-ID: <544604.patch.5b5da0808462@nixpkgs.nixlore.dev>
In-Reply-To: <544604@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604/commits/5b5da08084624c5edc46c6335f5ce674033d996a
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the hindsight-api meta-distribution, which propagates hindsight-api-slim (core) and exposes the hindsight-api server command. The upstream [all] extra pin is relaxed since the local-ML/embedded-DB extras are not packaged.

Assisted-by: Z.Ai/GLM
---
 .../python-modules/hindsight-api/default.nix  | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/hindsight-api/default.nix

diff --git a/pkgs/development/python-modules/hindsight-api/default.nix b/pkgs/development/python-modules/hindsight-api/default.nix
new file mode 100644
index 000000000000..a849e84d1f68
--- /dev/null
+++ b/pkgs/development/python-modules/hindsight-api/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  runCommand,
+  setuptools,
+  hindsight-api-slim,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hindsight-api";
+  version = "0.8.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "vectorize-io";
+    repo = "hindsight";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w6diZVKzRaRxrr0G3EOqA2nAl4r5VkQfepUZz8b7YJ8="; # same tag as slim
+  };
+  sourceRoot = "${finalAttrs.src.name}/hindsight-api";
+
+  build-system = [ setuptools ];
+
+  # Slim is wired in without the [all] extras (not packaged); rewrite the
+  # requirement to drop the extras marker and the ==0.8.4 pin
+  # (pythonRelaxDeps can't strip [all], hence substituteInPlace).
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'hindsight-api-slim[all]==0.8.4' 'hindsight-api-slim'
+  '';
+
+  dependencies = [ hindsight-api-slim ];
+
+  doCheck = false;
+
+  passthru.tests = {
+    import-test = finalAttrs.finalPackage.overrideAttrs {
+      doCheck = true;
+      pythonImportsCheck = [ "hindsight_api" ];
+    };
+    cli-help =
+      runCommand "${finalAttrs.pname}-cli-help-test"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          hindsight-api --help
+          touch $out
+        '';
+  };
+
+  meta = {
+    description = "Semantic agent memory API server";
+    homepage = "https://github.com/vectorize-io/hindsight";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.gdifolco ];
+    mainProgram = "hindsight-api";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bef1eb2b6ca3..5fa68ec3b2eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7681,6 +7681,8 @@ self: super: with self; {
 
   hikvision = callPackage ../development/python-modules/hikvision { };
 
+  hindsight-api = callPackage ../development/python-modules/hindsight-api { };
+
   hindsight-api-slim = callPackage ../development/python-modules/hindsight-api-slim { };
 
   hiredis = callPackage ../development/python-modules/hiredis { };
