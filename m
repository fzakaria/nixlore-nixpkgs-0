From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak-builder-tools: init at 0-unstable-2026-06-09
Date: Thu, 23 Jul 2026 01:04:40 +0000
Message-ID: <544735.patch.17d9b5607a18@nixpkgs.nixlore.dev>
In-Reply-To: <544735@nixpkgs.nixlore.dev>
References: <544735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544735/commits/17d9b5607a1847bc535cbdb9ae15fa186e6bb57b
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flatpak-cargo-generator.nix               | 29 +++++++++++
 .../flatpak-deno-generator.nix                | 32 ++++++++++++
 .../flatpak-dotnet-generator.nix              | 23 +++++++++
 .../flatpak-go-get-generator.nix              | 21 ++++++++
 .../flatpak-gradle-generator.nix              | 25 +++++++++
 .../flatpak-json2yaml.nix                     | 25 +++++++++
 .../flatpak-node-generator.nix                | 24 +++++++++
 .../flatpak-pip-generator.nix                 | 30 +++++++++++
 .../flatpak-poetry-generator.nix              | 27 ++++++++++
 .../fl/flatpak-builder-tools/package.nix      | 51 +++++++++++++++++++
 10 files changed, 287 insertions(+)
 create mode 100644 pkgs/by-name/fl/flatpak-builder-tools/flatpak-cargo-generator.nix
 create mode 100644 pkgs/by-name/fl/flatpak-builder-tools/flatpak-deno-generator.nix
 create mode 100644 pkgs/by-name/fl/flatpak-builder-tools/flatpak-dotnet-generator.nix
 create mode 100644 pkgs/by-name/fl/flatpak-builder-tools/flatpak-go-get-generator.nix
 create mode 100644 pkgs/by-name/fl/flatpak-builder-tools/flatpak-gradle-generator.nix
 create mode 100644 pkgs/by-name/fl/flatpak-builder-tools/flatpak-json2yaml.nix
 create mode 100644 pkgs/by-name/fl/flatpak-builder-tools/flatpak-node-generator.nix
 create mode 100644 pkgs/by-name/fl/flatpak-builder-tools/flatpak-pip-generator.nix
 create mode 100644 pkgs/by-name/fl/flatpak-builder-tools/flatpak-poetry-generator.nix
 create mode 100644 pkgs/by-name/fl/flatpak-builder-tools/package.nix

diff --git a/pkgs/by-name/fl/flatpak-builder-tools/flatpak-cargo-generator.nix b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-cargo-generator.nix
new file mode 100644
index 000000000000..510aedc4e178
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-cargo-generator.nix
@@ -0,0 +1,29 @@
+{
+  python3Packages,
+  src,
+  version,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  inherit src version;
+  pname = "flatpak-cargo-generator";
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/cargo";
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    pyyaml
+    tomlkit
+  ];
+
+  postInstall = ''
+    install -D flatpak-cargo-generator.py $out/bin/flatpak-cargo-generator
+  '';
+
+  installCheckPhase = ''
+    $out/bin/flatpak-cargo-generator --help
+  '';
+})
diff --git a/pkgs/by-name/fl/flatpak-builder-tools/flatpak-deno-generator.nix b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-deno-generator.nix
new file mode 100644
index 000000000000..940326bddfbf
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-deno-generator.nix
@@ -0,0 +1,32 @@
+{
+  deno,
+  lib,
+  makeWrapper,
+  src,
+  stdenvNoCC,
+  version,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit src version;
+  pname = "flatpak-deno-generator";
+
+  sourceRoot = "${finalAttrs.src.name}/deno";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/lib/flatpak-deno-generator
+    makeWrapper ${lib.getExe deno} $out/bin/flatpak-deno-generator \
+      --add-flag -RN \
+      --add-flag -W=. \
+      --add-flag $out/lib/flatpak-deno-generator/src/main.ts
+    cp -a * $out/lib/flatpak-deno-generator
+    runHook postInstall
+  '';
+
+  installCheckPhase = ''
+    $out/bin/flatpak-deno-generator --help
+  '';
+})
diff --git a/pkgs/by-name/fl/flatpak-builder-tools/flatpak-dotnet-generator.nix b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-dotnet-generator.nix
new file mode 100644
index 000000000000..b390e008d8f1
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-dotnet-generator.nix
@@ -0,0 +1,23 @@
+{
+  python3Packages,
+  src,
+  version,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  inherit src version;
+  pname = "flatpak-dotnet-generator";
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/dotnet";
+
+  build-system = with python3Packages; [ setuptools ];
+
+  postInstall = ''
+    install -D flatpak-dotnet-generator.py $out/bin/flatpak-dotnet-generator
+  '';
+
+  installCheckPhase = ''
+    $out/bin/flatpak-dotnet-generator --help
+  '';
+})
diff --git a/pkgs/by-name/fl/flatpak-builder-tools/flatpak-go-get-generator.nix b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-go-get-generator.nix
new file mode 100644
index 000000000000..fc73f2487040
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-go-get-generator.nix
@@ -0,0 +1,21 @@
+{
+  python3Packages,
+  src,
+  version,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  inherit src version;
+  pname = "flatpak-go-get-generator";
+  pyproject = false;
+
+  sourceRoot = "${finalAttrs.src.name}/go-get";
+
+  postInstall = ''
+    install -D flatpak-go-get-generator.py $out/bin/flatpak-go-get-generator
+  '';
+
+  installCheckPhase = ''
+    $out/bin/flatpak-go-get-generator --help
+  '';
+})
diff --git a/pkgs/by-name/fl/flatpak-builder-tools/flatpak-gradle-generator.nix b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-gradle-generator.nix
new file mode 100644
index 000000000000..586413f3aef6
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-gradle-generator.nix
@@ -0,0 +1,25 @@
+{
+  python3Packages,
+  src,
+  version,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  inherit src version;
+  pname = "flatpak-gradle-generator";
+  pyproject = false;
+
+  sourceRoot = "${finalAttrs.src.name}/gradle";
+
+  dependencies = with python3Packages; [
+    aiohttp
+  ];
+
+  postInstall = ''
+    install -D flatpak-gradle-generator.py $out/bin/flatpak-gradle-generator
+  '';
+
+  installCheckPhase = ''
+    $out/bin/flatpak-gradle-generator --help
+  '';
+})
diff --git a/pkgs/by-name/fl/flatpak-builder-tools/flatpak-json2yaml.nix b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-json2yaml.nix
new file mode 100644
index 000000000000..9abe3f5b7cae
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-json2yaml.nix
@@ -0,0 +1,25 @@
+{
+  python3Packages,
+  src,
+  version,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  inherit src version;
+  pname = "flatpak-json2yaml";
+  pyproject = false;
+
+  sourceRoot = "${finalAttrs.src.name}/flatpak-json2yaml";
+
+  dependencies = with python3Packages; [
+    pyyaml
+  ];
+
+  postInstall = ''
+    install -D flatpak-json2yaml.py $out/bin/flatpak-json2yaml
+  '';
+
+  installCheckPhase = ''
+    $out/bin/flatpak-json2yaml --help
+  '';
+})
diff --git a/pkgs/by-name/fl/flatpak-builder-tools/flatpak-node-generator.nix b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-node-generator.nix
new file mode 100644
index 000000000000..9cc548ab3f0a
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-node-generator.nix
@@ -0,0 +1,24 @@
+{
+  python3Packages,
+  src,
+  version,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  inherit src version;
+  pname = "flatpak-node-generator";
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/node";
+
+  build-system = with python3Packages; [ poetry-core ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    pyyaml
+  ];
+
+  installCheckPhase = ''
+    $out/bin/flatpak-node-generator --help
+  '';
+})
diff --git a/pkgs/by-name/fl/flatpak-builder-tools/flatpak-pip-generator.nix b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-pip-generator.nix
new file mode 100644
index 000000000000..46d01f53705a
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-pip-generator.nix
@@ -0,0 +1,30 @@
+{
+  python3Packages,
+  src,
+  version,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  inherit src version;
+  pname = "flatpak-pip-generator";
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/pip";
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    packaging
+    pyyaml
+    requirements-parser
+    tomli
+  ];
+
+  postInstall = ''
+    install -D flatpak-pip-generator.py $out/bin/flatpak-pip-generator
+  '';
+
+  installCheckPhase = ''
+    $out/bin/flatpak-pip-generator --help
+  '';
+})
diff --git a/pkgs/by-name/fl/flatpak-builder-tools/flatpak-poetry-generator.nix b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-poetry-generator.nix
new file mode 100644
index 000000000000..91b9301d98fa
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder-tools/flatpak-poetry-generator.nix
@@ -0,0 +1,27 @@
+{
+  python3Packages,
+  src,
+  version,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  inherit src version;
+  pname = "flatpak-poetry-generator";
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/poetry";
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    toml
+  ];
+
+  postInstall = ''
+    install -D flatpak-poetry-generator.py $out/bin/flatpak-poetry-generator
+  '';
+
+  installCheckPhase = ''
+    $out/bin/flatpak-poetry-generator --help
+  '';
+})
diff --git a/pkgs/by-name/fl/flatpak-builder-tools/package.nix b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
new file mode 100644
index 000000000000..0e05cfd3d755
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder-tools/package.nix
@@ -0,0 +1,51 @@
+{
+  buildEnv,
+  callPackage,
+  fetchFromGitHub,
+  lib,
+  unstableGitUpdater,
+  enableDeno ? false,
+}:
+let
+  version = "0-unstable-2026-06-09";
+  src = fetchFromGitHub {
+    owner = "flatpak";
+    repo = "flatpak-builder-tools";
+    rev = "737c0085912f9f7dabf9341d4608e2a77a51a73a";
+    hash = "sha256-fiSSy1858b3V6VFEViQq6nkU57XInnDsB5LByxfpgf4=";
+  };
+in
+buildEnv {
+  inherit version;
+  pname = "flatpak-builder-tools";
+
+  paths = [
+    (callPackage ./flatpak-cargo-generator.nix { inherit src version; })
+    (callPackage ./flatpak-dotnet-generator.nix { inherit src version; })
+    (callPackage ./flatpak-go-get-generator.nix { inherit src version; })
+    (callPackage ./flatpak-gradle-generator.nix { inherit src version; })
+    (callPackage ./flatpak-json2yaml.nix { inherit src version; })
+    (callPackage ./flatpak-node-generator.nix { inherit src version; })
+    (callPackage ./flatpak-pip-generator.nix { inherit src version; })
+    (callPackage ./flatpak-poetry-generator.nix { inherit src version; })
+  ]
+  ++ lib.optionals enableDeno [
+    (callPackage ./flatpak-deno-generator.nix { inherit src version; })
+  ];
+
+  pathsToLink = [ "/bin" ];
+
+  derivationArgs = {
+    inherit src;
+    strictDeps = true;
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Collection of community-contributed scripts to assist with building applications using Flatpak Builder";
+    homepage = "https://github.com/flatpak/flatpak-builder-tools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ RoGreat ];
+  };
+}
