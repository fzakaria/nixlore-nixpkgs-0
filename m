From: "Martin Wurm" <git@mart-w.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ufbt: init at 0.2.6
Date: Sun, 29 Mar 2026 23:43:38 +0000
Message-ID: <504844.patch.239417a0dbc4@nixpkgs.nixlore.dev>
In-Reply-To: <504844@nixpkgs.nixlore.dev>
References: <504844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504844/commits/239417a0dbc4669fba8197717583b101d5ce2435
X-GitHub-Login: mart-w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add ufbt, the build tool for Flipper Zero applications.
---
 pkgs/by-name/uf/ufbt/package.nix        | 44 +++++++++++++++++++++++++
 pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix | 33 +++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/uf/ufbt/package.nix
 create mode 100644 pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix

diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
new file mode 100644
index 000000000000..5e987f13d9b5
--- /dev/null
+++ b/pkgs/by-name/uf/ufbt/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  callPackage,
+  buildFHSEnv,
+  fetchFromGitHub,
+  python3Packages,
+  libz,
+
+  extraRuntimeDependencies ? [ ],
+}:
+# Wrap ufbt in an FHS wrapper as it dynamically downloads and executes toolchains
+let
+  version = "0.2.6";
+  ufbt-unwrapped = callPackage ./ufbt-unwrapped.nix { inherit version; };
+in
+buildFHSEnv {
+  pname = "ufbt";
+  inherit version;
+
+  targetPkgs =
+    pkgs:
+    [
+      ufbt-unwrapped
+      libz
+    ]
+    ++ extraRuntimeDependencies;
+
+  runScript = "ufbt";
+
+  extraInstallCommands = ''
+    ln -s ${ufbt-unwrapped}/bin/ufbt-bootstrap $out/bin/ufbt-bootstrap
+  '';
+
+  meta = {
+    changelog = "https://github.com/flipperdevices/flipperzero-ufbt/releases/tag/v${version}";
+    description = "Compact tool for building and debugging applications for Flipper Zero";
+    homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
+    license = with lib.licenses; [
+      gpl3
+    ];
+    maintainers = with lib.maintainers; [ mart-w ];
+    mainProgram = "ufbt";
+  };
+}
diff --git a/pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix b/pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix
new file mode 100644
index 000000000000..6e8ec98067f8
--- /dev/null
+++ b/pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix
@@ -0,0 +1,33 @@
+{
+  version,
+  fetchFromGitHub,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication {
+  pname = "ufbt-unwrapped";
+  inherit version;
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "flipperdevices";
+    repo = "flipperzero-ufbt";
+    rev = "v${version}";
+    sha256 = "sha256-PhuUzw/szzPakxgDf/7DYiL7reMGoFrG4CiOa2bBGd4=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools-git-versioning<2" "setuptools-git-versioning"
+  '';
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-git-versioning
+  ];
+
+  dependencies = with python3Packages; [
+    ansi
+    oslex
+  ];
+}
