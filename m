From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gz-tools: init at 2.0.4
Date: Mon, 11 Aug 2025 06:58:34 +0000
Message-ID: <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
In-Reply-To: <432725@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725/commits/54bdb7790a8035d24212e7f151483b6c5f42341b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-tools/package.nix | 114 +++++++++++++++++++++++++++
 pkgs/by-name/gz/gz-tools/test.yml    |   6 ++
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-tools/package.nix
 create mode 100644 pkgs/by-name/gz/gz-tools/test.yml

diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
new file mode 100644
index 000000000000..f5a40674f838
--- /dev/null
+++ b/pkgs/by-name/gz/gz-tools/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # native
+  cmake,
+  ruby,
+
+  # buildInputs
+  gz-cmake,
+  pkg-config,
+  makeWrapper,
+
+  # tests
+  ctestCheckHook,
+  versionCheckHook,
+
+  # passthru
+  nix-update-script,
+  replaceVarsWith,
+  testers,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gz-tools";
+  version = "2.0.4";
+
+  src = fetchFromGitHub {
+    owner = "gazebosim";
+    repo = "gz-tools";
+    tag = "gz-tools${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
+    hash = "sha256-WVeZg7Wreqz0eScbrgELEAsmpfr1Dy7HogZFjGEht/I=";
+  };
+
+  postPatch = ''
+    patchShebangs src/gz.in
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ruby
+  ];
+
+  buildInputs = [
+    gz-cmake
+    pkg-config
+    makeWrapper
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/gz --prefix PATH : ${lib.makeBinPath [ ruby ]}
+  '';
+
+  doCheck = true;
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  env = {
+    # `gz` globs `$GZ_CONFIG_PATH/*.yaml`, so this has to be a directory.
+    GZ_CONFIG_PATH = replaceVarsWith {
+      name = "test.yaml";
+      dir = ".";
+      src = ./test.yml;
+      replacements = {
+        inherit (finalAttrs) version;
+      };
+    };
+  };
+
+  versionCheckProgramArg = "--help";
+  versionCheckKeepEnvironment = "GZ_CONFIG_PATH";
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        ''gz-tools${lib.versions.major finalAttrs.version}_([\d\.]+)''
+      ];
+    };
+    tests = {
+      smoke = testers.runCommand {
+        name = "gz-tools-smoke-test";
+        nativeBuildInputs = [ finalAttrs.finalPackage ];
+        inherit (finalAttrs) env;
+        script = ''
+          gz --commands | grep -F "testcmd"
+          gz help | grep -F "testcmd"
+          gz help | grep -F "Use 'gz help <command>'"
+          touch $out
+        '';
+      };
+    };
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    changelog = "https://github.com/gazebosim/gz-tools/blob/${finalAttrs.src.tag}/Changelog.md";
+    description = "Gazebo Sim tools collection";
+    homepage = "https://gazebosim.org/";
+    downloadPage = "https://github.com/gazebosim/gz-tools";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+    platforms = lib.platforms.all;
+    mainProgram = "gz";
+  };
+})
diff --git a/pkgs/by-name/gz/gz-tools/test.yml b/pkgs/by-name/gz/gz-tools/test.yml
new file mode 100644
index 000000000000..50db13ba4840
--- /dev/null
+++ b/pkgs/by-name/gz/gz-tools/test.yml
@@ -0,0 +1,6 @@
+format: 1.0.0
+library_name: test
+library_version: "@version@"
+library_path: /dev/null
+commands:
+  - testcmd: Test command @version@
