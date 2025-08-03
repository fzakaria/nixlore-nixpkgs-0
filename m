From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] orb: init at 1.2.0
Date: Sun, 03 Aug 2025 15:03:47 +0000
Message-ID: <430663.patch.a2275bb1e9a0@nixpkgs.nixlore.dev>
In-Reply-To: <430663@nixpkgs.nixlore.dev>
References: <430663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430663/commits/a2275bb1e9a02016604239c00113193b0c8ad6d1
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orb/package.nix  | 73 ++++++++++++++++++++++++++++++++
 pkgs/by-name/or/orb/sources.json | 10 +++++
 pkgs/by-name/or/orb/update.sh    | 26 ++++++++++++
 3 files changed, 109 insertions(+)
 create mode 100644 pkgs/by-name/or/orb/package.nix
 create mode 100644 pkgs/by-name/or/orb/sources.json
 create mode 100755 pkgs/by-name/or/orb/update.sh

diff --git a/pkgs/by-name/or/orb/package.nix b/pkgs/by-name/or/orb/package.nix
new file mode 100644
index 000000000000..086c3a5fad56
--- /dev/null
+++ b/pkgs/by-name/or/orb/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  versionCheckHook,
+}:
+
+let
+  selectSystem =
+    sources:
+    sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "orb";
+  version = "1.2.0";
+
+  src = selectSystem {
+    x86_64-linux = fetchurl {
+      url = "https://pkgs.orb.net/stable/debian/pool/main/o/orb/orb_${finalAttrs.version}_amd64.deb";
+      hash = "sha256-+jU8jqB1AwnEDdTOR9cD+Xh+9Rub5aBFUbc7wd9Cm6w=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://pkgs.orb.net/stable/debian/pool/main/o/orb/orb_${finalAttrs.version}_arm64.deb";
+      hash = "sha256-srpgConQS+kw0XDuJOVjvbwNtvMcfUPi9ThyX4sq3W8=";
+    };
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  unpackPhase = ''
+    dpkg-deb -x $src .
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    cp usr/bin/orb $out/bin/orb
+  '';
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Continous internet monitor by Ookla";
+    longDescription = ''
+      Orb continously monitors the quality of your internet connections,
+      from any platform or device. Orb measures Responsiveness, Reliability & Speed,
+      without disruption, with easy to understand scores.
+    '';
+    changelog = "https://orb.net/the-forge/changelog/linux_cli-${finalAttrs.version}";
+    homepage = "https://orb.net";
+    license = lib.licenses.unfree;
+    mainProgram = "orb";
+    maintainers = with lib.maintainers; [
+      gepbird
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = with lib.platforms; linux; # upstream also supports darwin, open- and freebsd
+  };
+})
diff --git a/pkgs/by-name/or/orb/sources.json b/pkgs/by-name/or/orb/sources.json
new file mode 100644
index 000000000000..43f645bcf50c
--- /dev/null
+++ b/pkgs/by-name/or/orb/sources.json
@@ -0,0 +1,10 @@
+{
+  "x86_64-linux": {
+    "url": "https://pkgs.orb.net/stable/debian/pool/main/o/orb/orb_1.2.0_amd64.deb",
+    "hash": "sha256-+jU8jqB1AwnEDdTOR9cD+Xh+9Rub5aBFUbc7wd9Cm6w="
+  },
+  "aarch64-linux": {
+    "url": "https://pkgs.orb.net/stable/debian/pool/main/o/orb/orb_1.2.0_arm64.deb",
+    "hash": "sha256-srpgConQS+kw0XDuJOVjvbwNtvMcfUPi9ThyX4sq3W8="
+  }
+}
diff --git a/pkgs/by-name/or/orb/update.sh b/pkgs/by-name/or/orb/update.sh
new file mode 100755
index 000000000000..643f2b2576a7
--- /dev/null
+++ b/pkgs/by-name/or/orb/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash -p bash cacert curl nix jq common-updater-scripts
+set -euo pipefail
+
+currentVersion=$(nix eval --raw -f . orb.version)
+
+for i in \
+  "x86_64-linux https://pkgs.orb.net/stable/ubuntu/dists/orb/main/binary-amd64/Packages" \
+  "aarch64-linux https://pkgs.orb.net/stable/ubuntu/dists/orb/main/binary-arm64/Packages"
+do
+  set -- $i
+  system=$1
+  metadataUrl=$2
+
+  metadata=$(curl -s $metadataUrl)
+  version=$(echo "$metadata" | grep "^Version:" | head -n1 | cut -d' ' -f2)
+  sha256Hash=$(echo "$metadata" | grep "^SHA256:" | head -n1 | cut -d' ' -f2)
+
+  if [[ "$version" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+  fi
+
+  sriHash=$(nix hash convert --hash-algo sha256 --to sri $sha256Hash)
+  update-source-version orb $version $sriHash --system=$system --ignore-same-version
+done
