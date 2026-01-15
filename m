From: "Uros Karic" <hi@uros.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mole-cleaner: init at 1.21.0
Date: Thu, 15 Jan 2026 23:49:11 +0000
Message-ID: <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
In-Reply-To: <480523@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523/commits/2783179290cfa3291870aea4863a986caf38861b
X-GitHub-Login: djedlajn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |   6 ++
 pkgs/by-name/mo/mole-cleaner/package.nix | 102 +++++++++++++++++++++++
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/mo/mole-cleaner/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ef50ebc387ae..23b9ebe6b83d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6791,6 +6791,12 @@
     githubId = 10913120;
     name = "Dje4321";
   };
+  djedlajn = {
+    email = "hi@uros.dev";
+    github = "djedlajn";
+    githubId = 9012882;
+    name = "Uros Karic";
+  };
   djwf = {
     email = "dave@weller-fahy.com";
     github = "djwf";
diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
new file mode 100644
index 000000000000..10cb4ecd7c32
--- /dev/null
+++ b/pkgs/by-name/mo/mole-cleaner/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchurl,
+  coreutils,
+  gawk,
+  gdu,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  version = "1.21.0";
+
+  binaries = {
+    aarch64-darwin = fetchurl {
+      url = "https://github.com/tw93/Mole/releases/download/V${version}/binaries-darwin-arm64.tar.gz";
+      hash = "sha256-cIZslu8rxPpP516f/PAtytuR9lJIbB9jOrY2Bnl8ilY=";
+    };
+    x86_64-darwin = fetchurl {
+      url = "https://github.com/tw93/Mole/releases/download/V${version}/binaries-darwin-amd64.tar.gz";
+      hash = "sha256-YVJJrU2rCw8L5cNT2agBXIY3KDDqHEZdMOWa0rG0vYA=";
+    };
+  };
+
+in
+stdenvNoCC.mkDerivation {
+  pname = "mole-cleaner";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "tw93";
+    repo = "Mole";
+    tag = "V${version}";
+    hash = "sha256-HAKlivpOIpQ6vtEmyiFT33j4LzXahAqQGA3DwrU2bis=";
+  };
+
+  dontBuild = true;
+
+  postPatch = ''
+    substituteInPlace mole \
+      --replace-fail 'set -euo pipefail' \
+        'set -euo pipefail
+    export PATH="${
+      lib.makeBinPath [
+        coreutils
+        gawk
+        gdu
+      ]
+    }:$PATH"' \
+      --replace-fail 'SCRIPT_DIR="$(cd "$(dirname "''${BASH_SOURCE[0]}")" && pwd)"' \
+        'SCRIPT_DIR="@out@/libexec/mole"'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/libexec/mole $out/bin
+
+    # Substitute @out@ placeholder in the script
+    substituteInPlace mole --replace-fail '@out@' "$out"
+
+    # Install main script, lib, and bin shell scripts
+    cp mole $out/libexec/mole/
+    chmod +x $out/libexec/mole/mole
+    cp -r lib $out/libexec/mole/
+    cp -r bin $out/libexec/mole/
+    chmod +x $out/libexec/mole/bin/*.sh
+
+    # Install pre-built Go binaries to bin/ subdirectory and rename them
+    tar -xzf ${binaries.${stdenvNoCC.hostPlatform.system}} -C $out/libexec/mole/bin
+    mv $out/libexec/mole/bin/analyze-* $out/libexec/mole/bin/analyze-go
+    mv $out/libexec/mole/bin/status-* $out/libexec/mole/bin/status-go
+
+    # Create symlink in bin
+    ln -s $out/libexec/mole/mole $out/bin/mole
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  doInstallCheck = true;
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "CLI tool for cleaning and optimizing macOS";
+    homepage = "https://github.com/tw93/Mole";
+    changelog = "https://github.com/tw93/Mole/releases/tag/V${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.djedlajn ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    mainProgram = "mole";
+  };
+}
