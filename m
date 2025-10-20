From: "June Stepp" <git@junestepp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.lb-matching-tools: init at 2024.01.30.1
Date: Mon, 20 Oct 2025 19:56:07 +0000
Message-ID: <453976.patch.e9d565b25c8f@nixpkgs.nixlore.dev>
In-Reply-To: <453976@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976/commits/e9d565b25c8f7f38661bba5d5fd35f54966b69bd
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lb-matching-tools/default.nix             | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/lb-matching-tools/default.nix

diff --git a/pkgs/development/python-modules/lb-matching-tools/default.nix b/pkgs/development/python-modules/lb-matching-tools/default.nix
new file mode 100644
index 000000000000..856a641689ec
--- /dev/null
+++ b/pkgs/development/python-modules/lb-matching-tools/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  regex,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "lb-matching-tools";
+  version = "2024.01.30.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "metabrainz";
+    repo = "listenbrainz-matching-tools";
+    tag = "v${version}";
+    hash = "sha256-RQ4X6DKigQsNxaAWXB1meATKP+ddMUgkoAIyX8iIisU=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [ regex ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "lb_matching_tools" ];
+
+  meta = {
+    description = "ListenBrainz tools for matching metadata to and from MusicBrainz";
+    homepage = "https://github.com/metabrainz/listenbrainz-matching-tools";
+    changelog = "https://github.com/metabrainz/listenbrainz-matching-tools/releases/tag/${src.tag}";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.ngi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 79d3dc79a613..53d0d51a95cc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8186,6 +8186,8 @@ self: super: with self; {
 
   lazy-object-proxy = callPackage ../development/python-modules/lazy-object-proxy { };
 
+  lb-matching-tools = callPackage ../development/python-modules/lb-matching-tools { };
+
   lc7001 = callPackage ../development/python-modules/lc7001 { };
 
   lcd-i2c = callPackage ../development/python-modules/lcd-i2c { };
