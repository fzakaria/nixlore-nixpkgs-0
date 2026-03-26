From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beatoraja{,-bin}, lr2oraja{,-endlessdream}: init
Date: Thu, 26 Mar 2026 05:29:31 +0000
Message-ID: <503600.patch.a037192ab92e@nixpkgs.nixlore.dev>
In-Reply-To: <503600@nixpkgs.nixlore.dev>
References: <503600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503600/commits/a037192ab92e7173b8cf7e5ae8f106b12c3fda10
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../games/beatoraja/beatoraja-bin/default.nix |  49 +
 pkgs/games/beatoraja/beatoraja-bin/update.sh  |   6 +
 pkgs/games/beatoraja/beatoraja/default.nix    |  71 ++
 pkgs/games/beatoraja/beatoraja/update.sh      |  16 +
 pkgs/games/beatoraja/bokutachi-ir/default.nix |  59 ++
 pkgs/games/beatoraja/bokutachi-ir/deps.json   | 229 +++++
 pkgs/games/beatoraja/bokutachi-ir/update.sh   |  16 +
 pkgs/games/beatoraja/brook/default.nix        |  33 +
 pkgs/games/beatoraja/default.nix              |  73 ++
 .../beatoraja/groundbreaking/default.nix      |  40 +
 pkgs/games/beatoraja/jportaudio/default.nix   |  40 +
 pkgs/games/beatoraja/jportaudio/update.sh     |  16 +
 pkgs/games/beatoraja/launcher/default.nix     |  65 ++
 pkgs/games/beatoraja/launcher/launcher.sh     |  42 +
 pkgs/games/beatoraja/launcher/logo.svg        |  40 +
 .../lr2oraja-endlessdream/default.nix         |  75 ++
 .../beatoraja/lr2oraja-endlessdream/deps.json | 930 ++++++++++++++++++
 .../beatoraja/lr2oraja-endlessdream/update.sh |  16 +
 pkgs/games/beatoraja/lr2oraja/default.nix     |  73 ++
 pkgs/games/beatoraja/minir/default.nix        |  34 +
 pkgs/games/beatoraja/minir/update.sh          |  11 +
 pkgs/games/beatoraja/modernchic/default.nix   |  35 +
 pkgs/games/beatoraja/modernchic/update.sh     |  14 +
 pkgs/top-level/all-packages.nix               |   7 +
 24 files changed, 1990 insertions(+)
 create mode 100644 pkgs/games/beatoraja/beatoraja-bin/default.nix
 create mode 100755 pkgs/games/beatoraja/beatoraja-bin/update.sh
 create mode 100644 pkgs/games/beatoraja/beatoraja/default.nix
 create mode 100755 pkgs/games/beatoraja/beatoraja/update.sh
 create mode 100644 pkgs/games/beatoraja/bokutachi-ir/default.nix
 create mode 100644 pkgs/games/beatoraja/bokutachi-ir/deps.json
 create mode 100755 pkgs/games/beatoraja/bokutachi-ir/update.sh
 create mode 100644 pkgs/games/beatoraja/brook/default.nix
 create mode 100644 pkgs/games/beatoraja/default.nix
 create mode 100644 pkgs/games/beatoraja/groundbreaking/default.nix
 create mode 100644 pkgs/games/beatoraja/jportaudio/default.nix
 create mode 100755 pkgs/games/beatoraja/jportaudio/update.sh
 create mode 100644 pkgs/games/beatoraja/launcher/default.nix
 create mode 100644 pkgs/games/beatoraja/launcher/launcher.sh
 create mode 100644 pkgs/games/beatoraja/launcher/logo.svg
 create mode 100644 pkgs/games/beatoraja/lr2oraja-endlessdream/default.nix
 create mode 100644 pkgs/games/beatoraja/lr2oraja-endlessdream/deps.json
 create mode 100755 pkgs/games/beatoraja/lr2oraja-endlessdream/update.sh
 create mode 100644 pkgs/games/beatoraja/lr2oraja/default.nix
 create mode 100644 pkgs/games/beatoraja/minir/default.nix
 create mode 100755 pkgs/games/beatoraja/minir/update.sh
 create mode 100644 pkgs/games/beatoraja/modernchic/default.nix
 create mode 100755 pkgs/games/beatoraja/modernchic/update.sh

diff --git a/pkgs/games/beatoraja/beatoraja-bin/default.nix b/pkgs/games/beatoraja/beatoraja-bin/default.nix
new file mode 100644
index 000000000000..4c8c4d88d62f
--- /dev/null
+++ b/pkgs/games/beatoraja/beatoraja-bin/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "beatoraja-bin";
+  version = "0.8.8";
+
+  src = fetchzip {
+    url = "https://mocha-repository.info/download/beatoraja${finalAttrs.version}-modernchic.zip";
+    hash = "sha256-TujfJ7hgjEKs5NbGvwo3/nkbJFvcZ4mefgkdp6oQHw4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/beatoraja
+    cp -r * $out/share/beatoraja
+    rm $out/share/beatoraja/*.{bat,dll,command}
+    rm -r $out/share/beatoraja/{manual,ir}
+    rm -r $out/share/beatoraja/{bgm,sound,skin}/ModernChic
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Cross-platform rhythm game based on Java and libGDX";
+    homepage = "https://mocha-repository.info";
+    downloadPage = "https://mocha-repository.info/download.php";
+    license = with lib.licenses; [
+      gpl3Only
+      unfree # mocha IR
+    ];
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "x86_64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+  };
+})
diff --git a/pkgs/games/beatoraja/beatoraja-bin/update.sh b/pkgs/games/beatoraja/beatoraja-bin/update.sh
new file mode 100755
index 000000000000..7afe49f2f56e
--- /dev/null
+++ b/pkgs/games/beatoraja/beatoraja-bin/update.sh
@@ -0,0 +1,6 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -euo pipefail
+
+update-source-version beatoraja-bin.unwrapped $(grep -Eo '[0-9]+\.[0-9]+\.[0-9]' <(curl -s 'https://mocha-repository.info/download.php') | head -n 1)
diff --git a/pkgs/games/beatoraja/beatoraja/default.nix b/pkgs/games/beatoraja/beatoraja/default.nix
new file mode 100644
index 000000000000..23eec7b5af85
--- /dev/null
+++ b/pkgs/games/beatoraja/beatoraja/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchurl,
+  fetchFromGitHub,
+  ant,
+  makeWrapper,
+  stripJavaArchivesHook,
+  jdk,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "beatoraja";
+
+  # upstream stops tagging new releases; the actual version in the source repo is 0.8.7 as of 2025-09-29
+  version = "0.7.6-unstable-2025-09-29";
+
+  src = fetchFromGitHub {
+    owner = "exch-bms2";
+    repo = "beatoraja";
+    rev = "17c57c39b9a714ef4b2040100bc0726a04b9ce2a";
+    hash = "sha256-AvgaBSUnsZKdpca44Ke1fJ/mX6KyZhQv/RuuUYvMaic=";
+  };
+
+  nativeBuildInputs = [
+    ant
+    jdk
+    stripJavaArchivesHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    ant create_run_jar
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/beatoraja
+    install -Dm644 build/beatoraja.jar $out/share/beatoraja/beatoraja.jar
+    cp -ar folder skin defaultsound font random $out/share/beatoraja
+
+    # otherwise the game cannot load the font; upstream bug???
+    ln -s $out/share/beatoraja/font/* -t $out/share/beatoraja/skin/default
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Cross-platform rhythm game based on Java and libGDX";
+    homepage = "https://github.com/exch-bms2/beatoraja";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "x86_64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+      binaryNativeCode
+    ];
+  };
+})
diff --git a/pkgs/games/beatoraja/beatoraja/update.sh b/pkgs/games/beatoraja/beatoraja/update.sh
new file mode 100755
index 000000000000..cd2378591607
--- /dev/null
+++ b/pkgs/games/beatoraja/beatoraja/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -euo pipefail
+
+package=beatoraja.unwrapped
+
+repo=$(nix-instantiate --eval -A $package.src.owner --json | jq -r .)/$(nix-instantiate --eval -A $package.src.repo --json | jq -r .)
+response=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "https://api.github.com/repos/$repo/commits?per_page=1")
+rev=$(echo "$response" | jq -r '.[0].sha')
+date=$(echo "$response" | jq -r '.[0].commit.committer.date' | cut -c1-10)
+release=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "https://api.github.com/repos/$repo/releases?per_page=1" | jq -r '.[0].tag_name')
+if [[ $release == null ]]; then release=0; fi
+if [[ $release == v* ]]; then release=${release#v}; fi
+if [[ $release == build* ]]; then release=${release#build}; fi
+update-source-version $package $release-unstable-$date --rev=$rev
diff --git a/pkgs/games/beatoraja/bokutachi-ir/default.nix b/pkgs/games/beatoraja/bokutachi-ir/default.nix
new file mode 100644
index 000000000000..469d26d051d5
--- /dev/null
+++ b/pkgs/games/beatoraja/bokutachi-ir/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  fetchFromGitHub,
+  gradle,
+  beatoraja,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "bokutachi-ir";
+  version = "3.1.1-unstable-2026-01-24";
+
+  src = fetchFromGitHub {
+    owner = "zkldi";
+    repo = "tachi-beatoraja-ir";
+    rev = "9726c558d9b4baa588b25cfe5ec14271f930096e";
+    hash = "sha256-ccGB74SsOT74SsgAZWrCb29wvl8J5z/mnEZbJhcLIMA=";
+  };
+
+  nativeBuildInputs = [ gradle ];
+
+  mitmCache = gradle.fetchDeps {
+    pkg = finalAttrs.finalPackage;
+    data = ./deps.json;
+  };
+
+  __darwinAllowLocalNetworking = true;
+
+  preBuild = ''
+    mkdir external
+    ln -s ${beatoraja}/share/beatoraja/beatoraja.jar -t external
+
+    # set env var TCHIR_HOME, TCHIR_NAME, TCHIR_BASE_URL
+    source <(echo -n 'export '; sed -n 's| ./build.sh||p' bokutachi.sh)
+  '';
+
+  gradleBuildTask = "build";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 "$(find build/libs -name 'bokutachiIR-*-all.jar' | head -n1)" $out/share/beatoraja/ir/bokutachiIR.jar
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Tachi Internet Ranking implementation for the LR2oraja variant of beatoraja";
+    homepage = "https://github.com/zkldi/tachi-beatoraja-ir";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
+  };
+})
diff --git a/pkgs/games/beatoraja/bokutachi-ir/deps.json b/pkgs/games/beatoraja/bokutachi-ir/deps.json
new file mode 100644
index 000000000000..45aa80a3ca93
--- /dev/null
+++ b/pkgs/games/beatoraja/bokutachi-ir/deps.json
@@ -0,0 +1,229 @@
+{
+ "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
+ "!version": 1,
+ "https://plugins.gradle.org/m2": {
+  "com/fasterxml#oss-parent/55": {
+   "pom": "sha256-D14Y8rNev22Dn3/VSZcog/aWwhD5rjIwr9LCC6iGwE0="
+  },
+  "com/fasterxml#oss-parent/61": {
+   "pom": "sha256-NklRPPWX6RhtoIVZhqjFQ+Er29gF7e75wSTbVt0DZUQ="
+  },
+  "com/fasterxml#oss-parent/68": {
+   "pom": "sha256-Jer9ltriQra1pxCPVbLBQBW4KNqlq+I0KJ/W53Shzlc="
+  },
+  "com/fasterxml/jackson#jackson-bom/2.19.1": {
+   "pom": "sha256-um1o7qs6HME6d6it4hl/+aMqoc/+rHKEfUm63YLhuc4="
+  },
+  "com/fasterxml/jackson#jackson-parent/2.19.2": {
+   "pom": "sha256-Y5orY90F2k44EIEwOYXKrfu3rZ+FsdIyBjj2sR8gg2U="
+  },
+  "com/fasterxml/woodstox#woodstox-core/7.1.0": {
+   "jar": "sha256-gSZpIKHNxHMGqKK0cmyZ7Imz+/McJHDk9eR32dhXyp8=",
+   "pom": "sha256-+ZXFCx0gl18KjW8OUyK8jRPHiuPcGCcXdoQUlypmzIU="
+  },
+  "com/gradleup/shadow#com.gradleup.shadow.gradle.plugin/9.3.1": {
+   "pom": "sha256-yIQ/agfj0unj0+swNOFVvW/ctWE5kEyShO/95R16X6Q="
+  },
+  "com/gradleup/shadow#shadow-gradle-plugin/9.3.1": {
+   "jar": "sha256-lGB42YbsVs6P+NAWN9kPcJ8zPVg6tSCq3Y5EnTcE2Gc=",
+   "module": "sha256-IuNwRjPPGSGbTVGUqNKJDPfPTbctRA5g6BIlcS+na2w=",
+   "pom": "sha256-nLrNpEyjh3wt54LMo5iIGUYCimh4H/kOypnamAgO/JE="
+  },
+  "commons-codec#commons-codec/1.20.0": {
+   "jar": "sha256-avZllfn2p7tYzmZRjWiI1AtUfDZtImLwZnbu4ZUo/2Y=",
+   "pom": "sha256-r/ZFxYzUGsUYTZds6O443laU2Zq4dk1u5/FPcOrV+Ys="
+  },
+  "commons-io#commons-io/2.21.0": {
+   "jar": "sha256-fWQ6Kv6osFi3YqpvuQ5bJW9scpc5+LN4TDNw3cYJ6I0=",
+   "pom": "sha256-rkd5XnIYA+yP8d7tdL4oqBGgJxO9WjqwrGfCtYy2Nas="
+  },
+  "jakarta/platform#jakarta.jakartaee-bom/9.1.0": {
+   "pom": "sha256-35jgJmIZ/buCVigm15o6IHdqi6Aqp4fw8HZaU4ZUyKQ="
+  },
+  "jakarta/platform#jakartaee-api-parent/9.1.0": {
+   "pom": "sha256-p3AsSHAmgCeEtXl7YjMKi41lkr8PRzeyXGel6sgmWcA="
+  },
+  "org/apache#apache/35": {
+   "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
+  },
+  "org/apache/ant#ant-launcher/1.10.15": {
+   "jar": "sha256-XIVRmQMHoDIzbZjdrtVJo5ponwfU1Ma5UGAb8is9ahs=",
+   "pom": "sha256-ea+EKil53F/gAivAc8SYgQ7q2DvGKD7t803E3+MNrJU="
+  },
+  "org/apache/ant#ant-parent/1.10.15": {
+   "pom": "sha256-SYhPGHPFEHzCN/QoXER3R5uwgEvwc3OUgBsI114rvrA="
+  },
+  "org/apache/ant#ant/1.10.15": {
+   "jar": "sha256-djrNpKaViMnqiBepUoUf8ML8S/+h0IHCVl3EB/KdV5Q=",
+   "pom": "sha256-R4DmHoeBbu4fIdGE7Jl7Zfk9tfS5BCwXitsp4j50JdY="
+  },
+  "org/apache/commons#commons-parent/91": {
+   "pom": "sha256-0vi2/UgAtqrxIPWjgibV+dX8bbg3r5ni+bMwZ4aLmHI="
+  },
+  "org/apache/groovy#groovy-bom/4.0.27": {
+   "module": "sha256-1sIlTINHuEzahMr3SRShh8Lzd+QoTo2Ls/kBUhgQqos=",
+   "pom": "sha256-qkTrUr/f5h0ns+RQ0rNI2I3qo0N6tNnUmoQJU0j59vs="
+  },
+  "org/apache/logging/log4j#log4j-api/2.25.3": {
+   "jar": "sha256-6IZoKSD6D7nW62OV3LTeCIRD+GRsicXlhG4WjjJ/QG8=",
+   "module": "sha256-W+T3N0jWz53pXLci63n8rVvCQnk6l4p+cmbyNZGBHAw=",
+   "pom": "sha256-MoS+ZXOuuDNGz/a3RvoyXSPq3Z0JyOKG7R11kEoS3W4="
+  },
+  "org/apache/logging/log4j#log4j-bom/2.25.3": {
+   "pom": "sha256-ZleICHEo/mw6+dAlJEhTKvl4cRdmSB20k5a/AyWibK0="
+  },
+  "org/apache/logging/log4j#log4j-core/2.25.3": {
+   "jar": "sha256-Nit/y2W3OqRsxLxTq/TrIW9ESoO10aA3y2/f/wrp8Pk=",
+   "module": "sha256-ChRnoKtPxLJSc7VVHGCL15UguZ/SgRGgM9M4jwJVYwA=",
+   "pom": "sha256-ysGDRqDJErAmrVF/SE78POgyZ/LPambKhGmRL/GYaw0="
+  },
+  "org/apache/logging/log4j#log4j/2.25.3": {
+   "pom": "sha256-pbdIJFris5b1vKlHpJbtwI29vfeWmuLMsattS0lznn8="
+  },
+  "org/apache/maven#maven-api-annotations/4.0.0-rc-3": {
+   "jar": "sha256-XTSQ9yrTp+gr6IsnYp83xZ/SUxuuURw7E4ZkINXYYr0=",
+   "pom": "sha256-83HUqkRgxMwP4x0W20WC2+eGHvzS5nqvGEPimR8Xx0I="
+  },
+  "org/apache/maven#maven-api-xml/4.0.0-rc-3": {
+   "jar": "sha256-8+OzZCNzxp1MdEHUDroHZeHXROmStiGURS9epUUd/bo=",
+   "pom": "sha256-XxSOOelo08K3a4426hN3mJ8KeetDpqWa5yPZElzLXGE="
+  },
+  "org/apache/maven#maven-xml/4.0.0-rc-3": {
+   "jar": "sha256-BjxCTLR/dRZBJdXuolFnuTHdaU40Jo1QJHN050IR3Rk=",
+   "pom": "sha256-nZZekiyqwDYkl9J7v6UaRI+UydcTYjZnnGhSNwb3KYI="
+  },
+  "org/codehaus/plexus#plexus-utils/4.0.2": {
+   "jar": "sha256-iVcnTnX+LCeLFCjdFqDa7uHdOBUstu/4Fhd6wo/Mtpc=",
+   "pom": "sha256-UVHBO918w6VWlYOn9CZzkvAT/9MRXquNtfht5CCjZq8="
+  },
+  "org/codehaus/plexus#plexus-xml/4.1.0": {
+   "jar": "sha256-huan8HSE6LH3r2bZfTujyz1pKlRhtLHQordnDPV0jok=",
+   "pom": "sha256-uKO6h7WsMXVJUEngIXiIDKJczJ6rGkR9OKGbU3xXgk4="
+  },
+  "org/codehaus/plexus#plexus/20": {
+   "pom": "sha256-p7WUsAL8eRczyOlEcNCQRfT9aak61cN1dS8gV/hGM7Q="
+  },
+  "org/codehaus/woodstox#stax2-api/4.2.2": {
+   "jar": "sha256-phxI1VPvrXi8Af/8SsUovruuZMuuwXCypeOc9h61Gr4=",
+   "pom": "sha256-TpAuxVb8ZZi0HClS7BVz7cgVA35zMOxJIuq2GUImhuI="
+  },
+  "org/eclipse/ee4j#project/1.0.7": {
+   "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
+  },
+  "org/jdom#jdom2/2.0.6.1": {
+   "jar": "sha256-CyD0XjoP2PDRLNxTFrBndukCsTZdsAEYh2+RdcYPMCw=",
+   "pom": "sha256-VXleEBi4rmR7k3lnz4EKmbCFgsI3TnhzwShzTIyRS/M="
+  },
+  "org/jetbrains#annotations/13.0": {
+   "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
+   "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
+  },
+  "org/jetbrains/kotlin#kotlin-metadata-jvm/2.3.0": {
+   "jar": "sha256-DGQgOZHQIy2YnNXjZtYCjSexsIckCBgXi9UMJo7qtW8=",
+   "pom": "sha256-N51JdplIjLxv11nTN2QrRWLD2lI4g8NMH201PgZZvJc="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib/2.0.21": {
+   "jar": "sha256-8xzFPxBafkjAk2g7vVQ3Vh0SM5IFE3dLRwgFZBvtvAk=",
+   "module": "sha256-gf1tGBASSH7jJG7/TiustktYxG5bWqcpcaTd8b0VQe0=",
+   "pom": "sha256-/LraTNLp85ZYKTVw72E3UjMdtp/R2tHKuqYFSEA+F9o="
+  },
+  "org/junit#junit-bom/5.11.4": {
+   "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
+   "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
+  },
+  "org/junit#junit-bom/5.13.2": {
+   "module": "sha256-7WfhUiFASsQrXlmBAu33Yt1qlS3JUAHpwMTudKBOgoM=",
+   "pom": "sha256-Q7EQT7P9TvS3KpdR1B4Jwp8AHIvgD/OXIjjcFppzS0k="
+  },
+  "org/junit#junit-bom/5.13.4": {
+   "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
+   "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
+  },
+  "org/mockito#mockito-bom/4.11.0": {
+   "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
+  },
+  "org/springframework#spring-framework-bom/5.3.39": {
+   "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
+   "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
+  },
+  "org/vafer#jdependency/2.14": {
+   "jar": "sha256-HT3hIYOiqJada8b/Wtdx3l1W0ISXxdk+FopctxDiy/E=",
+   "pom": "sha256-yGRf/88P5qu8IVS8i/0Jysbgd2M4Kz6cGLXbmR7IFjk="
+  }
+ },
+ "https://repo.maven.apache.org/maven2": {
+  "com/fasterxml#oss-parent/38": {
+   "pom": "sha256-yD+PRd/cqNC2s2YcYLP4R4D2cbEuBvka1dHBodH5Zug="
+  },
+  "com/fasterxml/jackson#jackson-base/2.10.0": {
+   "pom": "sha256-r5dC9EUhQ/GySYSfgioZ84drb40wyufDVeu0oopIPQ4="
+  },
+  "com/fasterxml/jackson#jackson-bom/2.10.0": {
+   "pom": "sha256-LDGTpqe7yfycHmh8jwWtuWM7q8qAd6puqu4ZDYbhTVk="
+  },
+  "com/fasterxml/jackson#jackson-parent/2.10": {
+   "pom": "sha256-pQ24CCnE+JfG0OfpVHLLtDsOvs4TWmjjnCe4pv4z5IE="
+  },
+  "com/fasterxml/jackson/core#jackson-annotations/2.10.0": {
+   "jar": "sha256-d6CEYhl3SoJpvBs4zAApSQjTTnf4qdo02XZzmC91hT0=",
+   "pom": "sha256-FLGqxIj74H7Oqug/X8ppId8ETUX8hejG7DsW5zQ42tg="
+  },
+  "com/fasterxml/jackson/core#jackson-core/2.10.0": {
+   "jar": "sha256-aedpWx5Ag0+hJC/DKKQBBgeRHO03Bqt5q8dp1FEZdRM=",
+   "pom": "sha256-rZo5sYeQgaVlVuUCd2742RD5BHMfhlXFJoH/882kr54="
+  },
+  "com/fasterxml/jackson/core#jackson-databind/2.10.0": {
+   "jar": "sha256-jmxWbGf8YalsXfxKcdQw8lZXZXeOyabvIWxUYKmRG2A=",
+   "pom": "sha256-kAdHbEZ6U59DnFEiWw9s1MTiNNZ93pKaICEYZhAmkic="
+  },
+  "com/squareup/okhttp3#mockwebserver/4.9.0": {
+   "jar": "sha256-ukhDljT14oXeNfYTWIDEhZNLXUW7JvQs2dljbzxP9W0=",
+   "module": "sha256-zMu2WVFRQ1f+jXmHJy+jBDATJzG7ptHFwEwfQu1AY7U=",
+   "pom": "sha256-JsnVwAPf6H39FFPyhZVakfxRyhfgsxJDhgu+RCY+UlU="
+  },
+  "com/squareup/okhttp3#okhttp/4.9.0": {
+   "jar": "sha256-28K7BOywArn0BGJjzK2Zb0o9PFmgzJiDfjAKZwBXH3w=",
+   "module": "sha256-GJ1df9U+1LBPkODDb4VOX6sYIwsmM3rfUEyhl2vQH0k=",
+   "pom": "sha256-T4mS3eeEUJ6AkXyrvIQGpxN+Xyuiwa5bclD8GCpFvYg="
+  },
+  "com/squareup/okio#okio/2.8.0": {
+   "jar": "sha256-RJawbnOYL83YpTk/RuXfLOL6RGXfWJVFTKxooy8Ju8g=",
+   "module": "sha256-F7qrcnA4ml+mOrEoEYZNCgDzgWEbxOsEL6G9WRjtCWU=",
+   "pom": "sha256-JiFAaP1Mf0N6yP6FdoAqmp3BUcRXWCgHrZryry6MlIE="
+  },
+  "junit#junit/4.13": {
+   "jar": "sha256-S4Uy9jvcDgZhUH+UfrMkqVTR26xjGtGciqmgD+7R2GM=",
+   "pom": "sha256-mg3Ew/orCG5wgiZzfvS7N4R8PLHOTiA1F8CfYwWyJn4="
+  },
+  "org/hamcrest#hamcrest-core/1.3": {
+   "jar": "sha256-Zv3vkelzk0jfeglqo4SlaF9Oh1WEzOiThqekclHE2Ok=",
+   "pom": "sha256-/eOGp5BRc6GxA95quCBydYS1DQ4yKC4nl3h8IKZP+pM="
+  },
+  "org/hamcrest#hamcrest-parent/1.3": {
+   "pom": "sha256-bVNflO+2Y722gsnyelAzU5RogAlkK6epZ3UEvBvkEps="
+  },
+  "org/jetbrains#annotations/13.0": {
+   "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
+   "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib-common/1.4.0": {
+   "pom": "sha256-mOWaRFoySPWIEc5ngkhd5T+nf8b1rbPrdmp4sSMavQo="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib-common/1.4.10": {
+   "jar": "sha256-RoHy1DamjHUjWV2E7VdY4TgvnaD2fJHmqEhpDXESdP4=",
+   "pom": "sha256-Y0gOcqfU3nQrSab/kORfVEyjfz/hGvi0g5+c10dRXQA="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk7/1.4.10": {
+   "jar": "sha256-+VZjgMCHIseAzjPO7iPpjd92XKmPq9Pi+rrnl1yNIys=",
+   "pom": "sha256-ePL+HUjpnGSViTDM3EP85ZOUYOzfxl8wKCOgIdY8Ug0="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib-jdk8/1.4.10": {
+   "jar": "sha256-ObepRC16OGXg9KcyxWwdXaDhH/s7uCpGHTLesMDKdnM=",
+   "pom": "sha256-wvTXAILbv86mj9+nQonO8y355LXd81nwBgNt/xxbBtY="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib/1.4.10": {
+   "jar": "sha256-Aeywl4LAQrkxwYOazyGhiDQLKV0FQAr9bjQV1Edbjao=",
+   "pom": "sha256-pLnPu0u9pSOvHiTVLHdfucD3y1aOSLBl1FrrVuY8J2I="
+  }
+ }
+}
diff --git a/pkgs/games/beatoraja/bokutachi-ir/update.sh b/pkgs/games/beatoraja/bokutachi-ir/update.sh
new file mode 100755
index 000000000000..7df06566ab29
--- /dev/null
+++ b/pkgs/games/beatoraja/bokutachi-ir/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -euo pipefail
+
+package=beatoraja.pkgs.bokutachi-ir
+
+repo=$(nix-instantiate --eval -A $package.src.owner --json | jq -r .)/$(nix-instantiate --eval -A $package.src.repo --json | jq -r .)
+response=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "https://api.github.com/repos/$repo/commits?per_page=1")
+rev=$(echo "$response" | jq -r '.[0].sha')
+date=$(echo "$response" | jq -r '.[0].commit.committer.date' | cut -c1-10)
+release=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "https://api.github.com/repos/$repo/releases?per_page=1" | jq -r '.[0].tag_name')
+if [[ $release == null ]]; then release=0; fi
+if [[ $release == v* ]]; then release=${release#v}; fi
+if [[ $release == build* ]]; then release=${release#build}; fi
+update-source-version $package $release-unstable-$date --rev=$rev
diff --git a/pkgs/games/beatoraja/brook/default.nix b/pkgs/games/beatoraja/brook/default.nix
new file mode 100644
index 000000000000..e2fb4c1a9d28
--- /dev/null
+++ b/pkgs/games/beatoraja/brook/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "brook";
+  version = "1.0.3";
+
+  src = fetchzip {
+    url = "https://drive.usercontent.google.com/download?export=download&confirm=t&id=1ei0w7_gMkZ7TU9q79WkQ5RPnTIbhWbOk";
+    extension = "zip";
+    hash = "sha256-HljuIvleDY+NB28ukzKWmW2fWX8jgarFFejvY4GNUEE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/beatoraja/skin/isocosa_brook
+    cp -r * $out/share/beatoraja/skin/isocosa_brook
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Complete and Full HD skin written in JSON for beatoraja";
+    homepage = "https://www.gaftalk.com/blog/items/brook-beatoraja-skin/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/games/beatoraja/default.nix b/pkgs/games/beatoraja/default.nix
new file mode 100644
index 000000000000..4edb2eeb3388
--- /dev/null
+++ b/pkgs/games/beatoraja/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  pkgs,
+  symlinkJoin,
+  jdk,
+  jre,
+  gradle,
+  makeWrapper,
+}:
+
+let
+  mkBeatorajaPackage =
+    path:
+    let
+      beatorajaPackages = lib.makeExtensible (self: {
+        callPackage = lib.callPackageWith (pkgs // self);
+
+        jdk = jdk.override { enableJavaFX = true; };
+        jre = jre.override { enableJavaFX = true; };
+        gradle = gradle.override { java = self.jdk; };
+
+        jportaudio = self.callPackage ./jportaudio { };
+        launcher = self.callPackage ./launcher { };
+
+        beatoraja = self.callPackage path { };
+
+        # ir
+        bokutachi-ir = self.callPackage ./bokutachi-ir { };
+        minir = self.callPackage ./minir { };
+
+        # skin
+        brook = self.callPackage ./brook { };
+        groundbreaking = self.callPackage ./groundbreaking { };
+        modernchic = self.callPackage ./modernchic { };
+      });
+
+      wrapper =
+        packagesFun:
+        symlinkJoin {
+          inherit (beatorajaPackages.beatoraja) pname version;
+
+          paths = [
+            beatorajaPackages.beatoraja
+            beatorajaPackages.launcher
+          ]
+          ++ packagesFun beatorajaPackages;
+
+          nativeBuildInputs = [ makeWrapper ];
+
+          postBuild = ''
+            wrapProgram $out/bin/beatoraja --set BEATORAJA_HOME $out/share/beatoraja
+          '';
+
+          passthru = beatorajaPackages.beatoraja.passthru or { } // {
+            unwrapped = beatorajaPackages.beatoraja;
+            pkgs = beatorajaPackages;
+            withPackages = wrapper;
+          };
+
+          meta = beatorajaPackages.beatoraja.meta // {
+            inherit (beatorajaPackages.launcher.meta) mainProgram;
+          };
+        };
+    in
+    wrapper (_: [ ]);
+
+in
+{
+  beatoraja = mkBeatorajaPackage ./beatoraja;
+  beatoraja-bin = mkBeatorajaPackage ./beatoraja-bin;
+  lr2oraja = mkBeatorajaPackage ./lr2oraja;
+  lr2oraja-endlessdream = mkBeatorajaPackage ./lr2oraja-endlessdream;
+}
diff --git a/pkgs/games/beatoraja/groundbreaking/default.nix b/pkgs/games/beatoraja/groundbreaking/default.nix
new file mode 100644
index 000000000000..baf4c482775d
--- /dev/null
+++ b/pkgs/games/beatoraja/groundbreaking/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "groundbreaking";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "gdbg-dev";
+    repo = "GdbG_Skin";
+    tag = finalAttrs.version;
+    hash = "sha256-60ZoUKr2PVDbYhF80Z+OmPfHTbJSAA2NO21Pmh42ifg=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/beatoraja/skin/GroundbreakinG
+    cp -r * $out/share/beatoraja/skin/GroundbreakinG
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    attrPath = "beatoraja.pkgs.groundbreaking";
+  };
+
+  meta = {
+    description = "Skin for beatoraja";
+    homepage = "https://github.com/gdbg-dev/GdbG_Skin";
+    changelog = "https://github.com/gdbg-dev/GdbG_Skin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.unfree; # redistribution is prohibited as stated in readme
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/games/beatoraja/jportaudio/default.nix b/pkgs/games/beatoraja/jportaudio/default.nix
new file mode 100644
index 000000000000..a61d37bb928b
--- /dev/null
+++ b/pkgs/games/beatoraja/jportaudio/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  jre,
+  portaudio,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jportaudio";
+  version = "0-unstable-2026-02-13";
+
+  src = fetchFromGitHub {
+    owner = "philburk";
+    repo = "portaudio-java";
+    rev = "d185a5322ecbe8bd209e14e7341fb73d0c7d2cc3";
+    hash = "sha256-XG1bJm0hDSF4cE2OvQ5bvN8pmaKwIl9zDlsRCnTXnLc=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    jre
+    portaudio
+  ];
+
+  postInstall = ''
+    # the jportaudio library bundled in beatoraja looks for libjportaudio.so instead
+    ln -s $out/lib/libjportaudio_0_1_0.so $out/lib/libjportaudio.so
+  '';
+
+  meta = {
+    description = "Java wrapper for the PortAudio audio library";
+    homepage = "https://github.com/philburk/portaudio-java";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+  };
+})
diff --git a/pkgs/games/beatoraja/jportaudio/update.sh b/pkgs/games/beatoraja/jportaudio/update.sh
new file mode 100755
index 000000000000..8882903ccd28
--- /dev/null
+++ b/pkgs/games/beatoraja/jportaudio/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -euo pipefail
+
+package=beatoraja.passthru.jportaudio
+
+repo=$(nix-instantiate --eval -A $package.src.owner --json | jq -r .)/$(nix-instantiate --eval -A $package.src.repo --json | jq -r .)
+response=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "https://api.github.com/repos/$repo/commits?per_page=1")
+rev=$(echo "$response" | jq -r '.[0].sha')
+date=$(echo "$response" | jq -r '.[0].commit.committer.date' | cut -c1-10)
+release=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "https://api.github.com/repos/$repo/releases?per_page=1" | jq -r '.[0].tag_name')
+if [[ $release == null ]]; then release=0; fi
+if [[ $release == v* ]]; then release=${release#v}; fi
+if [[ $release == build* ]]; then release=${release#build}; fi
+update-source-version $package $release-unstable-$date --rev=$rev
diff --git a/pkgs/games/beatoraja/launcher/default.nix b/pkgs/games/beatoraja/launcher/default.nix
new file mode 100644
index 000000000000..2e33d6197cc0
--- /dev/null
+++ b/pkgs/games/beatoraja/launcher/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenvNoCC,
+  replaceVars,
+  jre,
+  openal,
+  jportaudio,
+  makeDesktopItem,
+  copyDesktopItems,
+  desktopToDarwinBundle,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "beatoraja-launcher";
+  version = "0.0.1";
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+  ]
+  ++ lib.optional stdenvNoCC.hostPlatform.isDarwin desktopToDarwinBundle;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ${
+      let
+        ldVar = if stdenvNoCC.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
+      in
+      replaceVars ./launcher.sh {
+        ldEnv = "${ldVar}=${
+          lib.makeLibraryPath [
+            openal
+            jportaudio
+          ]
+        }:$${ldVar}";
+        java = lib.getExe jre;
+      }
+    } $out/bin/beatoraja
+
+    # vendor a simple logo because the beatoraja upstream does not have one
+    install -Dm644 ${./logo.svg} $out/share/icons/hicolor/scalable/apps/beatoraja.svg
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "beatoraja";
+      comment = "BMS player";
+      desktopName = "beatoraja";
+      exec = "beatoraja %U";
+      icon = "beatoraja";
+      startupWMClass = "bms.player.beatoraja.MainLoader";
+      categories = [ "Game" ];
+    })
+  ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = lib.platforms.unix;
+    mainProgram = "beatoraja";
+  };
+}
diff --git a/pkgs/games/beatoraja/launcher/launcher.sh b/pkgs/games/beatoraja/launcher/launcher.sh
new file mode 100644
index 000000000000..9d692f67a675
--- /dev/null
+++ b/pkgs/games/beatoraja/launcher/launcher.sh
@@ -0,0 +1,42 @@
+#!/bin/bash
+
+runtime_home="${XDG_DATA_HOME:-$HOME/.local/share}/beatoraja"
+mkdir -p "$runtime_home"
+cd "$runtime_home"
+
+for src in folder random table; do
+  if [[ ! -e $src ]] && [[ -e $BEATORAJA_HOME/$src ]]; then
+    cp -Lr $BEATORAJA_HOME/$src .
+    chmod -R u+w $src
+  fi
+done
+
+for src in defaultsound font skin sound bgm; do
+  if [[ ! -e $BEATORAJA_HOME/$src ]]; then
+    continue
+  fi
+  if [[ -e $src ]] then
+    if [[ -L $src ]]; then
+      rm $src
+    else
+      mv $src $src.bak
+    fi
+  fi
+  ln -s $BEATORAJA_HOME/$src $src
+done
+
+irPath=""
+for ir in $BEATORAJA_HOME/ir/*; do
+  irPath="$irPath:$ir"
+done
+
+export @ldEnv@
+
+exec @java@ -Xms1g -Xmx4g \
+  -Dsun.java2d.opengl=true \
+  -Dawt.useSystemAAFontSettings=on \
+  -Dswing.aatext=true \
+  -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel \
+  -Dfile.encoding=utf-8 \
+  -cp "$BEATORAJA_HOME/beatoraja.jar$irPath" \
+  bms.player.beatoraja.MainLoader
diff --git a/pkgs/games/beatoraja/launcher/logo.svg b/pkgs/games/beatoraja/launcher/logo.svg
new file mode 100644
index 000000000000..92dfe81bfc8c
--- /dev/null
+++ b/pkgs/games/beatoraja/launcher/logo.svg
@@ -0,0 +1,40 @@
+<?xml version="1.0" encoding="UTF-8" standalone="no"?>
+<svg width="256" height="256" viewBox="0 0 256 256" version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:svg="http://www.w3.org/2000/svg">
+  <defs>
+    <filter id="shadow" x="-0.6" y="-0.3" width="2.2" height="1.6">
+      <feFlood result="flood" flood-opacity="0.5" flood-color="#000000" />
+      <feGaussianBlur result="blur" in="SourceGraphic" stdDeviation="8" />
+      <feComposite result="comp1" operator="in" in="flood" in2="blur" />
+      <feComposite operator="over" in="SourceGraphic" in2="comp1" />
+    </filter>
+    <clipPath id="frame">
+      <rect width="254" height="254" x="1" y="1" ry="31" rx="31" />
+    </clipPath>
+  </defs>
+  <g clip-path="url(#frame)">
+    <rect x="0" y="0" width="32" height="256" fill="#000000" />
+    <rect x="32" y="0" width="32" height="256" fill="#262626" />
+    <rect x="32" y="192" width="32" height="64" fill="#ffffff" />
+    <rect x="96" y="0" width="32" height="256" fill="#262626" />
+    <rect x="64" y="0" width="32" height="256" fill="#000000" />
+    <rect x="128" y="0" width="32" height="256" fill="#000000" />
+    <rect x="192" y="0" width="32" height="256" fill="#000000" />
+    <rect x="96" y="192" width="32" height="64" fill="#ffffff" />
+    <rect x="160" y="0" width="32" height="256" fill="#262626" />
+    <rect x="160" y="192" width="32" height="64" fill="#ffffff" />
+    <rect x="224" y="0" width="32" height="256" fill="#262626" />
+    <rect x="224" y="192" width="32" height="64" fill="#ffffff" />
+    <line x1="32" y1="0" x2="32" y2="192" stroke="#545454" stroke-width="2" />
+    <line x1="64" y1="0" x2="64" y2="192" stroke="#545454" stroke-width="2" />
+    <line x1="96" y1="0" x2="96" y2="192" stroke="#545454" stroke-width="2" />
+    <line x1="128" y1="0" x2="128" y2="192" stroke="#545454" stroke-width="2" />
+    <line x1="160" y1="0" x2="160" y2="192" stroke="#545454" stroke-width="2" />
+    <line x1="192" y1="0" x2="192" y2="192" stroke="#545454" stroke-width="2" />
+    <line x1="224" y1="0" x2="224" y2="192" stroke="#545454" stroke-width="2" />
+    <rect x="0" y="192" width="32" height="64" fill="#ff6974" filter="url(#shadow)" />
+    <rect x="64" y="192" width="32" height="64" fill="#6b7eff" filter="url(#shadow)" />
+    <rect x="128" y="192" width="32" height="64" fill="#6b7eff" filter="url(#shadow)" />
+    <rect x="192" y="192" width="32" height="64" fill="#6b7eff" filter="url(#shadow)" />
+  </g>
+  <rect stroke-width="4" width="252" height="252" x="2" y="2" ry="30" rx="30" fill="none" stroke="#4b4b4b" />
+</svg>
diff --git a/pkgs/games/beatoraja/lr2oraja-endlessdream/default.nix b/pkgs/games/beatoraja/lr2oraja-endlessdream/default.nix
new file mode 100644
index 000000000000..957c7a3d0775
--- /dev/null
+++ b/pkgs/games/beatoraja/lr2oraja-endlessdream/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenvNoCC,
+  gradle,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+# TODO: Endless Dream seems to have some audio issues with OpenAL, but PortAudio still works (tested with PipeWire).
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "lr2oraja-endlessdream";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "seraxis";
+    repo = "lr2oraja-endlessdream";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-Ugvbq/1nvzDp3pPpFJyuXHuonvrdmrbZUHE8K0aqB4c=";
+  };
+
+  postPatch = ''
+    # support jdk newer than 17
+    substituteInPlace core/build.gradle.kts --replace-fail 'languageVersion.set(JavaLanguageVersion.of(17))' ""
+  '';
+
+  nativeBuildInputs = [ gradle ];
+
+  gradleFlags = [
+    "-Dplatform=${if stdenvNoCC.hostPlatform.isDarwin then "macos" else "linux"}"
+    "-Darch=${if stdenvNoCC.hostPlatform.isAarch64 then "aarch64" else "x86-64"}"
+  ];
+
+  mitmCache = gradle.fetchDeps {
+    pkg = finalAttrs.finalPackage;
+    data = ./deps.json;
+  };
+
+  gradleBuildTask = "core:shadowJar";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/beatoraja
+    install -Dm644 dist/lr2oraja-*.jar $out/share/beatoraja/beatoraja.jar
+    cp -ar assets/{folder,skin,defaultsound,font,random} $out/share/beatoraja
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=v(\\d+\\.\\d+\\.\\d+)" ];
+    attrPath = "lr2oraja-endlessdream.unwrapped";
+  };
+
+  meta = {
+    description = "Fork of beatoraja with new features, based on LR2oraja";
+    homepage = "https://github.com/seraxis/lr2oraja-endlessdream";
+    changelog = "https://github.com/seraxis/lr2oraja-endlessdream/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+      binaryNativeCode
+    ];
+  };
+})
diff --git a/pkgs/games/beatoraja/lr2oraja-endlessdream/deps.json b/pkgs/games/beatoraja/lr2oraja-endlessdream/deps.json
new file mode 100644
index 000000000000..e2413621cbdd
--- /dev/null
+++ b/pkgs/games/beatoraja/lr2oraja-endlessdream/deps.json
@@ -0,0 +1,930 @@
+{
+ "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
+ "!version": 1,
+ "https://jitpack.io": {
+  "com/github/crykn/guacamole#core/0.3.5": {
+   "jar": "sha256-QDw4+j0J7zUXiP0rf1IqrHcllk0y0guFia5X0k8NMwU=",
+   "module": "sha256-+zZ1+tri0f6/zC6Mt9t0yCvt7+teRoVEmWCETcu5gP8=",
+   "pom": "sha256-Q3Ky1go2QqW5LmwMbhMKpvvor1ASakvG0Hrbi78XNLc="
+  },
+  "com/github/crykn/guacamole#gdx/0.3.5": {
+   "jar": "sha256-yUStGWb3uuSv7XjHRYFlXlk1qguela4aqobaz3NDR3o=",
+   "module": "sha256-tCj59Myw2Hjvl+P8nV5HhNOOW7Gt55dDwyMXFCoA/Zc=",
+   "pom": "sha256-qGvTbGYVodOvmCeTys3EAKonPf1ipDB3ljAnym1iR9g="
+  },
+  "space/earlygrey#shapedrawer/2.5.0": {
+   "jar": "sha256-kkMzCzYObVnLwpqlC3jnhOW6mwyraWRObr8Z2g8A4ZE=",
+   "pom": "sha256-HW1pg94fD4VBBwjW4tg0LT6yGkuTaJMRjQR2IYTNcVg="
+  }
+ },
+ "https://plugins.gradle.org/m2": {
+  "com/gradle#gradle-enterprise-gradle-plugin/3.16": {
+   "jar": "sha256-33jdzFc1pKMviNh+QkVBApf3Q3M2w2MIlSwPA0Ga0/M=",
+   "module": "sha256-amTvrPDrxa+jbY9kuZxPO76wSLZm6nsTF313wpSLn7U=",
+   "pom": "sha256-asHvzEb1NnlDqPhY13Y5wh26MfVgPPitgSPGf1We7B0="
+  },
+  "com/gradle/enterprise#com.gradle.enterprise.gradle.plugin/3.16": {
+   "pom": "sha256-7+PM3k9Q4XY+6zqgMBE4WPEljIlnbYrVTYIEU7Ygudw="
+  },
+  "org/gradle/kotlin#gradle-kotlin-dsl-plugins/4.2.1": {
+   "jar": "sha256-UU8yyenA0IAji9/8ASH0PRYEnFeFqadeuGYMTrplj/o=",
+   "module": "sha256-0w8XMxUzcV3LgIG4YvZjGUf4YPHLjgWjJcexiIz/KgA=",
+   "pom": "sha256-lMOWsjFHh+ZXZg516zxtQKFdolRygvFMJLsiXKuzJaI="
+  },
+  "org/gradle/kotlin/kotlin-dsl#org.gradle.kotlin.kotlin-dsl.gradle.plugin/4.2.1": {
+   "pom": "sha256-MR/57KF7D2ycyBBOu4jHPTikmFoEiLAWcLwr4J5aIyA="
+  },
+  "org/jetbrains#annotations/13.0": {
+   "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
+   "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
+  },
+  "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
+   "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
+   "pom": "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k="
+  },
+  "org/jetbrains/kotlin#kotlin-android-extensions/1.9.20": {
+   "jar": "sha256-t3EjlGnwrwfhgPdGz95qeVbCtiYeGuIOWx1iCg3Sm/8=",
+   "pom": "sha256-DXrbht5Z1d44B+3tGwlbyeFLAK3x3CUKX2LJw/VBg+Y="
+  },
+  "org/jetbrains/kotlin#kotlin-assignment/1.9.20": {
+   "module": "sha256-KfAzaty3JPax04XG7SfYv1FikHMXu8gvuaTjGJ8D5Gc=",
+   "pom": "sha256-MjMxOtdq5rpN2Npal4hCduW0aik7RJWLw1LKAdRm9+0="
+  },
+  "org/jetbrains/kotlin#kotlin-assignment/1.9.20/gradle81": {
+   "jar": "sha256-ztlN7cdMOUOlaRsY6tTRZzLwvbQQeLAoJND8foLj/uI="
+  },
+  "org/jetbrains/kotlin#kotlin-build-tools-api/1.9.20": {
+   "jar": "sha256-xyKUjFaDUs3BncioskXRSq5QfU3P/eansmxTXEcsGxc=",
+   "pom": "sha256-P7w3D4WHo9joDGny3M1lxVFzu0S505QuFVNrzjzNwaY="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/1.9.20": {
+   "jar": "sha256-olAk/l2oRA3gGvBFxPy5VKIvB4c47AJhYIXwz8V7JwI=",
+   "pom": "sha256-x9jfyJ5iFEJQRQa5SS+3YxF0BhIM6RByvAZ/+W0mTCM="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-runner/1.9.20": {
+   "jar": "sha256-SXacBG+NOSZUpKtSr3lUVb1B6I2Dkq6rkCjw7dXo1Qs=",
+   "pom": "sha256-XKJ9myEE4yMOf4Grqm62Eb85htdKAOVl4l7rGGENDYo="
+  },
+  "org/jetbrains/kotlin#kotlin-daemon-client/1.9.20": {
+   "jar": "sha256-WCIwy8/WXTa5S8nRJ/kAJLjPF9+kpn72qSnxTGwnZhw=",
+   "pom": "sha256-0qQYFjppSNcrBMvjUgOi4wXhw41WgJAXCshy+IH6k4E="
+  },
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/1.9.20": {
+   "jar": "sha256-qTnLXW7ip1jJKFvZ8yhoJL6r4S2aS19J94TQvKMp3qU=",
+   "pom": "sha256-zYkt52nMILl5jiJTjZljB0sF8cRI8uAat3VH7rZZfUE="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/1.9.20": {
+   "jar": "sha256-Klw2IuJGhYTRq32rOs2P+2BAO2N90GA69nXibToFQyk=",
+   "pom": "sha256-9L+gqiwjkuTyPia38aQZhlvrdqAW2BgIcrsIbMADWU4="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/1.9.20": {
+   "jar": "sha256-KHwmdl+GkuXrVQWFQSaBnPuwx9XUm75fRXcUJ+oZkT0=",
+   "module": "sha256-SD51d/Tp4tPKF/aqZPRlXUYDwrHQ5t/VlRVS70DV10U=",
+   "pom": "sha256-oZKj3Ob7gpwnvQgdggXYmJlp1R/D7J5tctzERt6H9ys="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/1.9.20/gradle81": {
+   "jar": "sha256-KHwmdl+GkuXrVQWFQSaBnPuwx9XUm75fRXcUJ+oZkT0="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/1.9.20": {
+   "jar": "sha256-xnsNiEn+vdmpZO2gvRZ8FnxNBWyo3TiSQdkuHXY8lJA=",
+   "pom": "sha256-1AENSzu56SQPPeDnjo31pYEjbzPWLoBwyP3yUxdwNZQ="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/1.9.20": {
+   "jar": "sha256-jRr4djLZUUjxIqn6CuKQPBnub6t9AeAX924NLJoCLCA=",
+   "module": "sha256-Hms5OB86T5sUl0VOgl+JQuDJxuw9wbii/WNuI3GV+Ks=",
+   "pom": "sha256-m6hUoroB+w9/7fl8b5P2W42otQ6jv1OQofuoDmQqMic="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/1.9.20": {
+   "jar": "sha256-f5MPDkVLdYGPX4l2ulFfOuyIdnGl/oU4Csl/BdqZhqc=",
+   "module": "sha256-OZaqq5tUbM9FWxyvDDFuoy6c5kb+tU6XOvTWn7YF8kg=",
+   "pom": "sha256-jXpoeFaRP5ydn96r2/hg6cEZ65WtmdXbXYisIya1FJs="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/1.9.20": {
+   "module": "sha256-VVJcPgNpJSnI8ZZgd4mtyO6xogfqEx+NnBwytJf35jY=",
+   "pom": "sha256-HOzt6DD+6ar1QulF/AQWZ1FYqlVgzGKYlcsvd3FBiTY="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/1.9.20/gradle81": {
+   "jar": "sha256-BJEPymUvjb6ASknI5ylxv2QdA82LRaBlukzhDGWE6qw="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/1.9.20": {
+   "module": "sha256-dyD4Rc/jGaoablsjOH5pIKNema5CGMoPb24H/RcTCTw=",
+   "pom": "sha256-bzukKj6YFwAoTJVhRu9NcWuJrb5dgDq5JVPewhY0QzA="
+  },
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/1.9.20": {
+   "jar": "sha256-ibYmCCiVMELjEKUlkqpbWV9fibZBzGo9OoFV75LYj/4=",
+   "pom": "sha256-l4D9xWeaTbGhcPpSEPVhzrKtRrb4Kchqwx/HjPkpbGU="
+  },
+  "org/jetbrains/kotlin#kotlin-native-utils/1.9.20": {
+   "jar": "sha256-sPkrySU6kH8M4oUyhkP+ijbCftSUtcWRnuCcKSbY6NI=",
+   "pom": "sha256-8+9ZeAaTG0DO7YHZG2nnzHp4Z+zO2S20S7/mEkd2xbw="
+  },
+  "org/jetbrains/kotlin#kotlin-project-model/1.9.20": {
+   "jar": "sha256-JhqbQOJA4lmsNZwWk4AC7MbAhDSlxuXlv/7iQqPFAhg=",
+   "pom": "sha256-4FhEBdW+70QKZrKQ1uTA3UPqll3DW3cMHqMmSofSczw="
+  },
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver/1.9.20": {
+   "module": "sha256-goKuJEBF/oGCFBPZSL8mp+/ncYNCGxcOZVj+TC3ORMA=",
+   "pom": "sha256-IV1w6BR2xN00PCyRSi9WEhODOXvM4Z8ITLsCqpK2kGM="
+  },
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver/1.9.20/gradle81": {
+   "jar": "sha256-MDCZRpW7ZaAXvjPiQzLpKtDTwdkLyifA9KL3lStV74M="
+  },
+  "org/jetbrains/kotlin#kotlin-scripting-common/1.9.20": {
+   "jar": "sha256-WqCEd8tz95J0E67Gg6SqOz+Z6HvgYwJVzml0UqGkLWU=",
+   "pom": "sha256-GH6fO3S9VqCDZJgYx7mkD4vCP2IBKwinvJnD+ohr/wM="
+  },
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/1.9.20": {
+   "jar": "sha256-IYHdDE1SxvaWrZ8Xk0IzeQ9NaCNLFBjWN2/aflw3TE4=",
+   "pom": "sha256-JmEo2/Q1466/7mU1fd4QLJ7ZKd/rCQHla+eMoUjFc/c="
+  },
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/1.9.20": {
+   "jar": "sha256-3Jq29pxZKtHx0uK5lLl1CdDuCUgL6mvHce7u8wceuBc=",
+   "pom": "sha256-bbowA+jK3LFJkt/xNOhmyrWQXquA4nAj3kHCY4WDgZg="
+  },
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/1.9.20": {
+   "jar": "sha256-gJ9zvdTdd2auHvLO2WiJbOnAPWpf5t5vZ5l3iFH3W9M=",
+   "pom": "sha256-v4gcbi/Go36p0J/+mMoHLfzajcgoj9ibJMrcYLFNt14="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib/2.0.21": {
+   "jar": "sha256-8xzFPxBafkjAk2g7vVQ3Vh0SM5IFE3dLRwgFZBvtvAk=",
+   "module": "sha256-gf1tGBASSH7jJG7/TiustktYxG5bWqcpcaTd8b0VQe0=",
+   "pom": "sha256-/LraTNLp85ZYKTVw72E3UjMdtp/R2tHKuqYFSEA+F9o="
+  },
+  "org/jetbrains/kotlin#kotlin-tooling-core/1.9.20": {
+   "jar": "sha256-iTjrl+NjINqj5vsqYP0qBbIy/0pVcXPFAZ8EW4gy2fQ=",
+   "pom": "sha256-c9r0kUA5KLFcSTCVeuABrPBPazpLwo/kqld37wlwntY="
+  },
+  "org/jetbrains/kotlin#kotlin-util-io/1.9.20": {
+   "jar": "sha256-x0/aqunXn98DMn7oc4JR4CSySyTYtTd6GkKaw7f3LMo=",
+   "pom": "sha256-rbH0NbMLIlY6oK5X0/Y5YkWYhIennq+uOOZnb9ggKok="
+  },
+  "org/jetbrains/kotlin#kotlin-util-klib/1.9.20": {
+   "jar": "sha256-xFPv4noGMtFhUb/fAIShK4zAGf0ss0LiuIkqzM5OkbI=",
+   "pom": "sha256-Vuv6PpLwCiXzwL/tyaYxCV4oYsj/m6WY+T5pGkCe7c0="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.5.0": {
+   "jar": "sha256-eNbMcTX4TWkv83Uvz9H6G74JQNffcGUuTx6u7Ax4r7s=",
+   "module": "sha256-yIXdAoEHbFhDgm3jF+PLzcPYhZ2+71OuHPrNG5xg+W4=",
+   "pom": "sha256-U2IuA3eN+EQPwBIgGjW7S9/kAWTv7GErvvze7LL/wqs="
+  }
+ },
+ "https://repo.maven.apache.org/maven2": {
+  "com/badlogicgames/gdx#gdx-backend-lwjgl3/1.13.1": {
+   "jar": "sha256-lj1JooRtKU0Tpb6y2ajlG9fTL6x4o1v+yiPr+PHsLWQ=",
+   "module": "sha256-fACKJ3lFBHgoOzXmqyXOUjTmS2iwPHyNNDppZeeIKq8=",
+   "pom": "sha256-lCDfSCDBOs09UQP8wwN+QD6/4+wBtjz92Voo31ygkqc="
+  },
+  "com/badlogicgames/gdx#gdx-freetype-platform/1.13.1": {
+   "pom": "sha256-4Eb0yljD8nVIBD9VqSb8noKGNDV2hPRxYDaGuovCiGY="
+  },
+  "com/badlogicgames/gdx#gdx-freetype-platform/1.13.1/natives-desktop": {
+   "jar": "sha256-POJSTGjkvPPRXl4YEy5uvmDO6crL9fnpreEN37sUAh0="
+  },
+  "com/badlogicgames/gdx#gdx-freetype/1.13.1": {
+   "jar": "sha256-/jltzFvVc//rTSksDbfS+hLtHaS9ytKGKYK3TqlKt/U=",
+   "module": "sha256-baF9Kv1HmF9+mf+VSmzkWnFYErRIimwZOk4LsEd0GXg=",
+   "pom": "sha256-YtYZ0GFBPwp3ge2+T7sMArpUb+hy4DO+ndZv5Dg0xkw="
+  },
+  "com/badlogicgames/gdx#gdx-jnigen-loader/2.5.2": {
+   "jar": "sha256-34HyPP1nhcUtNeEI7qo5MPVZ1NJ3CmEC51ynv6b58no=",
+   "module": "sha256-jwtii5G9Ez24XxUuFZMprPf0tmeDvR32AcNZfcJRIiQ=",
+   "pom": "sha256-i0dgu2bbPz+ZuEBj7z6ZDWOhzZx81XSlatf07kvRdoc="
+  },
+  "com/badlogicgames/gdx#gdx-platform/1.13.1": {
+   "pom": "sha256-ehxb4QgaQzk9TSCA+z1d/qPVm5gSuCyeQIOrgZr5oms="
+  },
+  "com/badlogicgames/gdx#gdx-platform/1.13.1/natives-desktop": {
+   "jar": "sha256-ZzctWFj2lkvfV4L7fJYcF0Nx9UPdOH3zAx0X1LmKqWU="
+  },
+  "com/badlogicgames/gdx#gdx/1.13.1": {
+   "jar": "sha256-1YYOr1eHpAg+FBg65H2pnT5pCAKcqZaRlHu9CFK0kmQ=",
+   "module": "sha256-/CC8+gBUDTOsJ79PbSNDQ0wpbw80uJgndvL4h4RwY3c=",
+   "pom": "sha256-mlDcqVvaMGaU2977badZ+qeaYbfQZQKaq8DkHTVtm7g="
+  },
+  "com/badlogicgames/gdx-controllers#gdx-controllers-core/2.2.3": {
+   "jar": "sha256-mONKsUmJoPsqyIG6IaxNEqbOTeQoPzmypPFlumEqOlA=",
+   "pom": "sha256-UFwJ02ifZMr31qLz/PeKizwEFLIuRH4BlTHJDBCqmGU="
+  },
+  "com/badlogicgames/gdx-controllers#gdx-controllers-desktop/2.2.3": {
+   "jar": "sha256-UkirjqKl+0SixFdVEQLsNAP/JYm6hKImCti8cv6X6oM=",
+   "pom": "sha256-yc9KDEo6Bu+vBLORaza3fL3F71YdCpy6GhdiPxH8Tt8="
+  },
+  "com/badlogicgames/jamepad#jamepad/2.0.20.0": {
+   "jar": "sha256-6fFqB9SpRCSs0DiOw6P+TsZLfhiWxlgUwv9rRisTs2Y=",
+   "module": "sha256-vXFX36GUJsdj2VgYbnHR3+lKnBRgBeEI9pwUameDrmY=",
+   "pom": "sha256-+gwaoDndosNqw/VslH3vLEOptLnkbCPhrqddHQaZ3eQ="
+  },
+  "com/badlogicgames/jlayer#jlayer/1.0.1-gdx": {
+   "jar": "sha256-qrze3C4/pBxOE4hwUj10MzfxiZMQgGMLoaIoVTjNAPs=",
+   "pom": "sha256-nGCRe2JnOIvFeWpSDswPF8ed2hVGUM0FQdTEE4ghv0k="
+  },
+  "com/fasterxml#oss-parent/38": {
+   "pom": "sha256-yD+PRd/cqNC2s2YcYLP4R4D2cbEuBvka1dHBodH5Zug="
+  },
+  "com/fasterxml#oss-parent/43": {
+   "pom": "sha256-5VhcwcNwebLjgXqJl5RXNvFYgxhE1Z0OTTpFsnYR+SY="
+  },
+  "com/fasterxml#oss-parent/45": {
+   "pom": "sha256-8AXsCuN62UoNBg2Lo7eeZllRD7tepeRkw1jZHDPDwXs="
+  },
+  "com/fasterxml#oss-parent/55": {
+   "pom": "sha256-D14Y8rNev22Dn3/VSZcog/aWwhD5rjIwr9LCC6iGwE0="
+  },
+  "com/fasterxml#oss-parent/58": {
+   "pom": "sha256-VnDmrBxN3MnUE8+HmXpdou+qTSq+Q5Njr57xAqCgnkA="
+  },
+  "com/fasterxml#oss-parent/61": {
+   "pom": "sha256-NklRPPWX6RhtoIVZhqjFQ+Er29gF7e75wSTbVt0DZUQ="
+  },
+  "com/fasterxml/jackson#jackson-base/2.13.4": {
+   "pom": "sha256-mLCDRvqSLes3r7AnE9UKbFaEglA3TGQZgVOj+dy3mHk="
+  },
+  "com/fasterxml/jackson#jackson-bom/2.13.4": {
+   "pom": "sha256-Q16Uk92qluUZlb6DsxN26//Ss3Nh2FZ+HqFOHGTD8Nc="
+  },
+  "com/fasterxml/jackson#jackson-bom/2.17.2": {
+   "pom": "sha256-H0crC8IATVz0IaxIhxQX+EGJ5481wElxg4f9i0T7nzI="
+  },
+  "com/fasterxml/jackson#jackson-parent/2.13": {
+   "pom": "sha256-K7qJl4Fyrx7/y00UPQmSGj8wgspNzxIrHe2Yv1WyrVc="
+  },
+  "com/fasterxml/jackson#jackson-parent/2.17": {
+   "pom": "sha256-rubeSpcoOwQOQ/Ta1XXnt0eWzZhNiSdvfsdWc4DIop0="
+  },
+  "com/fasterxml/jackson/core#jackson-annotations/2.13.4": {
+   "jar": "sha256-rFsnpjSUI5HKEThQ7n2wHfFJmiQBdAISY1AcBfxlO0Q=",
+   "module": "sha256-ZJ1qJ3AYLGNh7Y4tbqVG5fcSPvemL+f60TXUMYQVbY8=",
+   "pom": "sha256-UmalLcc54yE+HEzC1WV7rsjvdFPy69voNfewVujCdkM="
+  },
+  "com/fasterxml/jackson/core#jackson-core/2.13.4": {
+   "jar": "sha256-TC4EMgDt2e57pvw3i9XBd4SlvyOI4VLSCAaLUf0IOc8=",
+   "module": "sha256-ey1e+kapE4SOqafBKlpcHhEuYQSZyaFymdQgkuNbZ/A=",
+   "pom": "sha256-J7amQohUbimGQeyKE+Jn+u5n8tihEzzaTuNH3vKyu7o="
+  },
+  "com/fasterxml/jackson/core#jackson-databind/2.13.4": {
+   "jar": "sha256-yfr/Qg2eLH4eRxHb7r7CUGoyyZQgJyEcXCk9jYeAfrY=",
+   "module": "sha256-aSwx9EBtF10GxZ2W6LFmX3vVzsHLVOajXKys5UeAgng=",
+   "pom": "sha256-djq8V1MxovuD1AI54eUJ6W/0Iu+GvaX4/1g9+LSr2D0="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-xml/2.13.4": {
+   "jar": "sha256-dvvwzt1Rr2oTq6OcJ8jCmlooDcJO5mV31VnkZg2HCc4=",
+   "module": "sha256-SsZsmwYuUei3UDmAtKaM2m7CXdR0D397SXM1t5F7fzE=",
+   "pom": "sha256-4MmLoLhSMl83wk2NuU0835MAy8kccFxfUmpr31FkvO4="
+  },
+  "com/fasterxml/woodstox#woodstox-core/6.3.1": {
+   "jar": "sha256-iznLbyjT+Ub7wKJWPcylUKWXRx4WLWCj+iKBMkmNFYQ=",
+   "pom": "sha256-QlFr0Fgps1OWuHPz+JuCs+r4cIBXbF6Zu24lTTfh8GU="
+  },
+  "com/fasterxml/woodstox#woodstox-core/7.1.0": {
+   "jar": "sha256-gSZpIKHNxHMGqKK0cmyZ7Imz+/McJHDk9eR32dhXyp8=",
+   "pom": "sha256-+ZXFCx0gl18KjW8OUyK8jRPHiuPcGCcXdoQUlypmzIU="
+  },
+  "com/github/tommyettinger#formic/0.1.4": {
+   "jar": "sha256-Z2EU15M5i05odST5M0w+gwV9tf2SrTvhWu/fgL+f9A8=",
+   "pom": "sha256-CEk6BMpP49hLA+0Zk/SqbSxPVbNfpz//BPF7BBgpUl8="
+  },
+  "com/google/code/findbugs#jsr305/3.0.2": {
+   "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
+   "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
+  },
+  "com/google/elemental2#elemental2-core/1.0.0-RC1": {
+   "jar": "sha256-8dBq65MQv/Ax62m5LOeoPekmq+piJktBot4GM9QRz9A=",
+   "pom": "sha256-KcgyeHpTGNH3CG8Nr+HlgTEMkyY36rq5MVZfd3a39RE="
+  },
+  "com/google/elemental2#elemental2-dom/1.0.0-RC1": {
+   "jar": "sha256-AV4TEbVjfHd31qUdl9rXkjaloSYwzQLrUr3jwSbRd+M=",
+   "pom": "sha256-xVbFNA4XXqyFJNGFT2TqpfhCgftcBjhX2y9Ri/duxsk="
+  },
+  "com/google/elemental2#elemental2-promise/1.0.0-RC1": {
+   "jar": "sha256-Ex7PfFxenPDa3uKHfJp1Dji4W61Yd3Rue74aHGpjdCQ=",
+   "pom": "sha256-5grqrurb7dlng88oWL6Goa62bhawGUbIOL3xff9aDrg="
+  },
+  "com/google/jsinterop#base/1.0.0-RC1": {
+   "jar": "sha256-BThsuoNxrdAhEsYaoT066BzSnq5vGB540x/i6KByFZ8=",
+   "pom": "sha256-aLl7WCr+ifuVtJK3Ook15A5QnbIs69ZtphNyQLO1ga0="
+  },
+  "com/google/jsinterop#jsinterop-annotations/1.0.2": {
+   "jar": "sha256-/K9Ecx9bamBvpCim0ant4R3GKMb30PkcI1qnHjN78BQ=",
+   "pom": "sha256-HS7o4bTut+N9Ly7cZQllkGir2rshfD3cZ1ZJnM/jVC8="
+  },
+  "com/google/jsinterop#jsinterop/1.0.2": {
+   "pom": "sha256-0Cy/VYb+dvAOLku1O1V2juQDK/7u4c78kNYbBcj4YBY="
+  },
+  "com/gradleup/shadow#com.gradleup.shadow.gradle.plugin/8.3.9": {
+   "pom": "sha256-X1JDKxA0EtcPFOu/SvrafYKwkH6Bp2R8ft33fOCwtI4="
+  },
+  "com/gradleup/shadow#shadow-gradle-plugin/8.3.9": {
+   "jar": "sha256-O1Eeb5uDXD4ejTij79NT3Rvm+EscyEjayE+LEzQ9bTs=",
+   "module": "sha256-eGV/psYpI0r/AlWjIfjlcuC6s8TqfIQtkEMQ74PsfiM=",
+   "pom": "sha256-cTONPY+1fQawFrYldjbbAMsLXExE1FQDwhywvF+oKoY="
+  },
+  "commons-codec#commons-codec/1.15": {
+   "pom": "sha256-yG7hmKNaNxVIeGD0Gcv2Qufk2ehxR3eUfb5qTjogq1g="
+  },
+  "commons-codec#commons-codec/1.16.1": {
+   "pom": "sha256-uCbd2S+dfMZDcaAvoIMMFU1nyYNw6lSi0ZbnLrWQrSg="
+  },
+  "commons-codec#commons-codec/1.19.0": {
+   "jar": "sha256-XDiB5PVWhV6cUykn7gyd/elMxmdg1YBcAxpZiHBwr18=",
+   "pom": "sha256-4PMmn6I94MgxMMVln1+VFMxUIsC830Xy6uAEp4ufyjQ="
+  },
+  "commons-dbutils#commons-dbutils/1.6": {
+   "jar": "sha256-vULoeeM6/qz2xZvdU4Kph+sBcgKFfFCbvRyI4VvJqXQ=",
+   "pom": "sha256-m2UphRNq3EeXYzNWQPcV0HlwSAkbm42Jjx5j2jO9vy4="
+  },
+  "commons-io#commons-io/2.15.1": {
+   "pom": "sha256-Fxoa+CtnWetXQLO4gJrKgBE96vEVMDby9ERZAd/T+R0="
+  },
+  "commons-io#commons-io/2.19.0": {
+   "jar": "sha256-gkJokZtLYvn0DwjFQ4HeWZOwePWGZ+My0XNIrgGdcrk=",
+   "pom": "sha256-VCt6UC7WGVDRuDEStRsWF9NAfjpN9atWqY12Dg+MWVA="
+  },
+  "commons-io#commons-io/2.20.0": {
+   "jar": "sha256-35C7oP48tYa38WTnj+j49No/LdXCf6ZF+IgQDMwl3XI=",
+   "pom": "sha256-vb34EHLBkO6aixgaXFj1vZF6dQ+xOiVt679T9dvTOio="
+  },
+  "io/github/llm96#ebur128java/1.2.6-2": {
+   "jar": "sha256-sopjCbNop/QbxGw/lgCa9q42W6Ik499DXJdOg6Q6wAI=",
+   "pom": "sha256-z74XYKmal4Dfl/E1SKfkUyO5lUSS/lwbAyJ+IeGx/bc="
+  },
+  "io/github/spair#imgui-java-binding/1.89.0": {
+   "jar": "sha256-pTnuTCuGq+w4jMt9+Ei3blth+2Qqpg+bKVHOfg4kDBQ=",
+   "module": "sha256-x8PTmnU0dcvi/2BpeWToOACBxENiCrB23EJhlEnxqzo=",
+   "pom": "sha256-av325iswvptXNxwckiDJ+GIrV2jClrKXSsxPDFarU88="
+  },
+  "io/github/spair#imgui-java-lwjgl3/1.89.0": {
+   "jar": "sha256-EGTmqBdDaswXeNLfjg93LjKYbMsTCwIip6COXpZtGJM=",
+   "module": "sha256-nC7UbTOjwFuTDJm1m/MBhThjhNQwWSJmOu9YvjBAJvQ=",
+   "pom": "sha256-tSgz9cRWnmhGTJKAUrn2RPKMBoa+LJ7cw/S64o3HmI4="
+  },
+  "io/github/spair#imgui-java-natives-linux/1.89.0": {
+   "jar": "sha256-Wz6bpm9o2MpUhkG5t7Bj78c7UshanGZ/zJPVCIdFusc=",
+   "module": "sha256-WahoIvMuFVLYQpYsmiYrjd6GghCTP7KyFnoCrCxgmY0=",
+   "pom": "sha256-YXMnhb0NfZl6k4uMiJpUZTWgi5FO7iZcy2Tl6vq4fp4="
+  },
+  "io/github/spair#imgui-java-natives-macos/1.89.0": {
+   "jar": "sha256-/fxHGaleiKJkSH/cVfKUrBEUB6cqz1TmErdAD/Jygd4=",
+   "module": "sha256-x5hSQxOQZT/QDiO/+wyxb2qmiKCJsT3o/slZemN+xE8=",
+   "pom": "sha256-K1s3fC1pRwOCm+PyFJKEiqC8GM2M0+OznsBGRWYnG2M="
+  },
+  "io/github/spair#imgui-java-natives-windows/1.89.0": {
+   "jar": "sha256-6qgBNd+T7agZaAUkGM0chbmHyCThLGCN1jCPtVQ52jo=",
+   "module": "sha256-OLmosHp0GbC+4RBX0fUHmoMs0UIN/IeXMVIhwdWO0/c=",
+   "pom": "sha256-hpAs7Ds0Yk8vF/CEapyJWknb7LL85/8IAYfNUYnhvLg="
+  },
+  "jakarta/platform#jakarta.jakartaee-bom/9.1.0": {
+   "pom": "sha256-35jgJmIZ/buCVigm15o6IHdqi6Aqp4fw8HZaU4ZUyKQ="
+  },
+  "jakarta/platform#jakartaee-api-parent/9.1.0": {
+   "pom": "sha256-p3AsSHAmgCeEtXl7YjMKi41lkr8PRzeyXGel6sgmWcA="
+  },
+  "net/java/dev/jna#jna-platform/5.13.0": {
+   "jar": "sha256-R017iPbpcAm27B2YwwJN2VwjGHxl2r+8NTMbysPRc90=",
+   "pom": "sha256-Y7IMivBXyYGW+HieGiGm3d8Cqo84XmsEtLT58N8lcGY="
+  },
+  "net/java/dev/jna#jna/5.13.0": {
+   "jar": "sha256-ZtT4GaBipRodVie//CP6xV0Wd/Dgof66FEqr3WcKZLs=",
+   "pom": "sha256-9RXCV4F49FJH7Mp6nh2xCVMbHELyQk4lPO6w9rjUI3Q="
+  },
+  "org/apache#apache/13": {
+   "pom": "sha256-/1E9sDYf1BI3vvR4SWi8FarkeNTsCpSW+BEHLMrzhB0="
+  },
+  "org/apache#apache/23": {
+   "pom": "sha256-vBBiTgYj82V3+sVjnKKTbTJA7RUvttjVM6tNJwVDSRw="
+  },
+  "org/apache#apache/30": {
+   "pom": "sha256-Y91KOTqcDfyzFO/oOHGkHSQ7yNIAy8fy0ZfzDaeCOdg="
+  },
+  "org/apache#apache/31": {
+   "pom": "sha256-VV0MnqppwEKv+SSSe5OB6PgXQTbTVe6tRFIkRS5ikcw="
+  },
+  "org/apache#apache/33": {
+   "pom": "sha256-14vYUkxfg4ChkKZSVoZimpXf5RLfIRETg6bYwJI6RBU="
+  },
+  "org/apache#apache/35": {
+   "pom": "sha256-6il9zRFBNui46LYwIw1Sp2wvxp9sXbJdZysYVwAHKLg="
+  },
+  "org/apache/ant#ant-launcher/1.10.15": {
+   "jar": "sha256-XIVRmQMHoDIzbZjdrtVJo5ponwfU1Ma5UGAb8is9ahs=",
+   "pom": "sha256-ea+EKil53F/gAivAc8SYgQ7q2DvGKD7t803E3+MNrJU="
+  },
+  "org/apache/ant#ant-parent/1.10.15": {
+   "pom": "sha256-SYhPGHPFEHzCN/QoXER3R5uwgEvwc3OUgBsI114rvrA="
+  },
+  "org/apache/ant#ant/1.10.15": {
+   "jar": "sha256-djrNpKaViMnqiBepUoUf8ML8S/+h0IHCVl3EB/KdV5Q=",
+   "pom": "sha256-R4DmHoeBbu4fIdGE7Jl7Zfk9tfS5BCwXitsp4j50JdY="
+  },
+  "org/apache/commons#commons-compress/1.26.1": {
+   "jar": "sha256-J7tdQPN8O7cgW0oFQCR98FdxXp9su9l9Ymq4tQMYuwQ=",
+   "pom": "sha256-X0SKAh2IyW84QN/mGRKNYuXPticSzW5m3KincElFsG4="
+  },
+  "org/apache/commons#commons-csv/1.14.1": {
+   "jar": "sha256-Mr4OHnZnMJL10Sy3kL0qy2wqsExOpu/GnqXuF5EcJP4=",
+   "pom": "sha256-ld9zUwLAq5LOwForUeInB1jhXwpkGG3mVmLrFI69l/0="
+  },
+  "org/apache/commons#commons-lang3/3.14.0": {
+   "jar": "sha256-e5a/PuaJSau1vEZVWawnDgVRWW+jRSP934kOxBjd4Tw=",
+   "pom": "sha256-EQQ4hjutN8KPkGv4cBbjjHqMdYujIeCdEdxaI2Oo554="
+  },
+  "org/apache/commons#commons-parent/34": {
+   "pom": "sha256-Oi5p0G1kHR87KTEm3J4uTqZWO/jDbIfgq2+kKS0Et5w="
+  },
+  "org/apache/commons#commons-parent/52": {
+   "pom": "sha256-ddvo806Y5MP/QtquSi+etMvNO18QR9VEYKzpBtu0UC4="
+  },
+  "org/apache/commons#commons-parent/64": {
+   "pom": "sha256-bxljiZToNXtO1zRpb5kgV++q+hI1ZzmYEzKZeY4szds="
+  },
+  "org/apache/commons#commons-parent/65": {
+   "pom": "sha256-bPNJX8LmrJE6K38uA/tZCPs/Ip+wbTNY3EVnjVrz424="
+  },
+  "org/apache/commons#commons-parent/66": {
+   "pom": "sha256-SP1tyEblax9AhmDRY+dTAPnjhLtjvkgqgIKiHXKo25w="
+  },
+  "org/apache/commons#commons-parent/81": {
+   "pom": "sha256-NI1OfBMb5hFMhUpxnOekQwenw5vTZghJd7JP0prQ7bQ="
+  },
+  "org/apache/commons#commons-parent/85": {
+   "pom": "sha256-0Yn/LAAn6Wu2XTHm8iftKvlmFps2rx6XPdW6CJJtx7U="
+  },
+  "org/apache/groovy#groovy-bom/4.0.22": {
+   "module": "sha256-Ul0/SGvArfFvN+YAL9RlqygCpb2l9MZWf778copo5mY=",
+   "pom": "sha256-Hh9rQiKue/1jMgA+33AgGDWZDb1GEGsWzduopT4832U="
+  },
+  "org/apache/logging#logging-parent/11.3.0": {
+   "pom": "sha256-pcmFtW/hxYQzOTtQkabznlufeFGN2PySE0aQWZtk19A="
+  },
+  "org/apache/logging/log4j#log4j-api/2.24.1": {
+   "jar": "sha256-bne7Ip/I3K8JA4vutekDCyLp4BtRtFiwGDzmaevMku8=",
+   "pom": "sha256-IzAaISnUEAiZJfSvQa7LUlhKPcxFJoI+EyNOyst+c+M="
+  },
+  "org/apache/logging/log4j#log4j-bom/2.24.1": {
+   "pom": "sha256-vGPPsrS5bbS9cwyWLoJPtpKMuEkCwUFuR3q1y3KwsNM="
+  },
+  "org/apache/logging/log4j#log4j-core/2.24.1": {
+   "jar": "sha256-ALzziEcsqApocBQYF2O2bXdxd/Isu/F5/WDhsaybybA=",
+   "pom": "sha256-JyQstBek3xl47t/GlYtFyJgg+WzH9NFtH0gr/CN24M0="
+  },
+  "org/apache/logging/log4j#log4j/2.24.1": {
+   "pom": "sha256-+NcAm1Rl2KhT0QuEG8Bve3JnXwza71OoDprNFDMkfto="
+  },
+  "org/apache/maven#maven-api-annotations/4.0.0-rc-3": {
+   "jar": "sha256-XTSQ9yrTp+gr6IsnYp83xZ/SUxuuURw7E4ZkINXYYr0=",
+   "pom": "sha256-83HUqkRgxMwP4x0W20WC2+eGHvzS5nqvGEPimR8Xx0I="
+  },
+  "org/apache/maven#maven-api-xml/4.0.0-rc-3": {
+   "jar": "sha256-8+OzZCNzxp1MdEHUDroHZeHXROmStiGURS9epUUd/bo=",
+   "pom": "sha256-XxSOOelo08K3a4426hN3mJ8KeetDpqWa5yPZElzLXGE="
+  },
+  "org/apache/maven#maven-xml/4.0.0-rc-3": {
+   "jar": "sha256-BjxCTLR/dRZBJdXuolFnuTHdaU40Jo1QJHN050IR3Rk=",
+   "pom": "sha256-nZZekiyqwDYkl9J7v6UaRI+UydcTYjZnnGhSNwb3KYI="
+  },
+  "org/bytedeco#ffmpeg/6.0-1.5.9": {
+   "jar": "sha256-OMQ3IYVp+GH9Q/FaqBCz65r0vbAqcAP1TE1FRZA3gHk=",
+   "pom": "sha256-RqN5+pR8LHCscCCXrnDJIVq0B3jXVJQLT1x7spASxjU="
+  },
+  "org/bytedeco#ffmpeg/6.0-1.5.9/linux-x86_64": {
+   "jar": "sha256-OybcJmok2lQsASoI5EW4ohJwPRUtDw5GY919JTvr6Bk="
+  },
+  "org/bytedeco#javacpp-presets/1.5.9": {
+   "pom": "sha256-JLElZkAbx3I/RkkL0QYQara+m5ZdtSBFhhIzROTRLrA="
+  },
+  "org/bytedeco#javacpp/1.5.9": {
+   "jar": "sha256-H4V4DNoIS6Ef4GEVWDl9AkhhVHdyJu7e5kDShnzkIx0=",
+   "pom": "sha256-VVuJ0u4peRX+vO2TIkojypi+1VpR5/YrbHuCDIf3Wbk="
+  },
+  "org/bytedeco#javacpp/1.5.9/linux-x86_64": {
+   "jar": "sha256-Qz/Tec+Af1UHMYt32DrUbDCnezS+q4aNX5Jbk51zrvc="
+  },
+  "org/bytedeco#javacv/1.5.9": {
+   "jar": "sha256-TWCFl6BOaQkeYPD0hqzWi4zYRSSPjXbsSMrmW09+VTg=",
+   "pom": "sha256-uj1y+PGFrO+qYwthA6Z2k1ZI493iHKccoD7XPRklVfQ="
+  },
+  "org/codehaus/plexus#plexus-utils/4.0.2": {
+   "jar": "sha256-iVcnTnX+LCeLFCjdFqDa7uHdOBUstu/4Fhd6wo/Mtpc=",
+   "pom": "sha256-UVHBO918w6VWlYOn9CZzkvAT/9MRXquNtfht5CCjZq8="
+  },
+  "org/codehaus/plexus#plexus-xml/4.1.0": {
+   "jar": "sha256-huan8HSE6LH3r2bZfTujyz1pKlRhtLHQordnDPV0jok=",
+   "pom": "sha256-uKO6h7WsMXVJUEngIXiIDKJczJ6rGkR9OKGbU3xXgk4="
+  },
+  "org/codehaus/plexus#plexus/20": {
+   "pom": "sha256-p7WUsAL8eRczyOlEcNCQRfT9aak61cN1dS8gV/hGM7Q="
+  },
+  "org/codehaus/woodstox#stax2-api/4.2.1": {
+   "jar": "sha256-Z4Vn5ItRpCxlxpnyZlOa09Z21LGlsK19iezoudV3JXk=",
+   "pom": "sha256-edpBDIwPRqP46K2zDWwkzNYGW272v96HvZfpiB6gouc="
+  },
+  "org/codehaus/woodstox#stax2-api/4.2.2": {
+   "jar": "sha256-phxI1VPvrXi8Af/8SsUovruuZMuuwXCypeOc9h61Gr4=",
+   "pom": "sha256-TpAuxVb8ZZi0HClS7BVz7cgVA35zMOxJIuq2GUImhuI="
+  },
+  "org/eclipse/ee4j#project/1.0.7": {
+   "pom": "sha256-IFwDmkLLrjVW776wSkg+s6PPlVC9db+EJg3I8oIY8QU="
+  },
+  "org/java-websocket#Java-WebSocket/1.6.0": {
+   "jar": "sha256-6uKSE+TxZRVjnCiVcgDwEbOWf//K2hlizwJV0kkZwi8=",
+   "pom": "sha256-qOhNVTw015Pi6n5KVLBz9E3bC7RC9N1vrQzs11XRzqw="
+  },
+  "org/jcraft#jorbis/0.0.17": {
+   "jar": "sha256-4GfymjcBQmtn7ZcwNpScbljKW7U+73JAsuceKG0lKp4=",
+   "pom": "sha256-GN47DZMq+Zgy202DL2g1B/vdWgsMJN1oDoTOb1cYLiQ="
+  },
+  "org/jdom#jdom2/2.0.6.1": {
+   "jar": "sha256-CyD0XjoP2PDRLNxTFrBndukCsTZdsAEYh2+RdcYPMCw=",
+   "pom": "sha256-VXleEBi4rmR7k3lnz4EKmbCFgsI3TnhzwShzTIyRS/M="
+  },
+  "org/jetbrains#annotations/13.0": {
+   "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
+   "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
+  },
+  "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
+   "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
+   "pom": "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k="
+  },
+  "org/jetbrains/kotlin#kotlin-android-extensions/1.9.20": {
+   "jar": "sha256-t3EjlGnwrwfhgPdGz95qeVbCtiYeGuIOWx1iCg3Sm/8=",
+   "pom": "sha256-DXrbht5Z1d44B+3tGwlbyeFLAK3x3CUKX2LJw/VBg+Y="
+  },
+  "org/jetbrains/kotlin#kotlin-assignment-compiler-plugin-embeddable/1.9.20": {
+   "jar": "sha256-xiG4V/X+ExIZ2FduGR0G8tt6bfgPoUnQRsMuuiaQat0=",
+   "pom": "sha256-Df0Ud50u4/gHw+/3IBxl0jNX87jMEYK0sFbkdJX9UoE="
+  },
+  "org/jetbrains/kotlin#kotlin-build-tools-api/1.9.20": {
+   "jar": "sha256-xyKUjFaDUs3BncioskXRSq5QfU3P/eansmxTXEcsGxc=",
+   "pom": "sha256-P7w3D4WHo9joDGny3M1lxVFzu0S505QuFVNrzjzNwaY="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/1.9.20": {
+   "jar": "sha256-olAk/l2oRA3gGvBFxPy5VKIvB4c47AJhYIXwz8V7JwI=",
+   "pom": "sha256-x9jfyJ5iFEJQRQa5SS+3YxF0BhIM6RByvAZ/+W0mTCM="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-runner/1.9.20": {
+   "jar": "sha256-SXacBG+NOSZUpKtSr3lUVb1B6I2Dkq6rkCjw7dXo1Qs=",
+   "pom": "sha256-XKJ9myEE4yMOf4Grqm62Eb85htdKAOVl4l7rGGENDYo="
+  },
+  "org/jetbrains/kotlin#kotlin-daemon-client/1.9.20": {
+   "jar": "sha256-WCIwy8/WXTa5S8nRJ/kAJLjPF9+kpn72qSnxTGwnZhw=",
+   "pom": "sha256-0qQYFjppSNcrBMvjUgOi4wXhw41WgJAXCshy+IH6k4E="
+  },
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/1.9.20": {
+   "jar": "sha256-qTnLXW7ip1jJKFvZ8yhoJL6r4S2aS19J94TQvKMp3qU=",
+   "pom": "sha256-zYkt52nMILl5jiJTjZljB0sF8cRI8uAat3VH7rZZfUE="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/1.9.20": {
+   "jar": "sha256-Klw2IuJGhYTRq32rOs2P+2BAO2N90GA69nXibToFQyk=",
+   "pom": "sha256-9L+gqiwjkuTyPia38aQZhlvrdqAW2BgIcrsIbMADWU4="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/1.9.20": {
+   "jar": "sha256-KHwmdl+GkuXrVQWFQSaBnPuwx9XUm75fRXcUJ+oZkT0=",
+   "module": "sha256-SD51d/Tp4tPKF/aqZPRlXUYDwrHQ5t/VlRVS70DV10U=",
+   "pom": "sha256-oZKj3Ob7gpwnvQgdggXYmJlp1R/D7J5tctzERt6H9ys="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/1.9.20/gradle81": {
+   "jar": "sha256-KHwmdl+GkuXrVQWFQSaBnPuwx9XUm75fRXcUJ+oZkT0="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/1.9.20": {
+   "jar": "sha256-xnsNiEn+vdmpZO2gvRZ8FnxNBWyo3TiSQdkuHXY8lJA=",
+   "pom": "sha256-1AENSzu56SQPPeDnjo31pYEjbzPWLoBwyP3yUxdwNZQ="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/1.9.20": {
+   "jar": "sha256-jRr4djLZUUjxIqn6CuKQPBnub6t9AeAX924NLJoCLCA=",
+   "module": "sha256-Hms5OB86T5sUl0VOgl+JQuDJxuw9wbii/WNuI3GV+Ks=",
+   "pom": "sha256-m6hUoroB+w9/7fl8b5P2W42otQ6jv1OQofuoDmQqMic="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-model/1.9.20": {
+   "jar": "sha256-f5MPDkVLdYGPX4l2ulFfOuyIdnGl/oU4Csl/BdqZhqc=",
+   "module": "sha256-OZaqq5tUbM9FWxyvDDFuoy6c5kb+tU6XOvTWn7YF8kg=",
+   "pom": "sha256-jXpoeFaRP5ydn96r2/hg6cEZ65WtmdXbXYisIya1FJs="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/1.9.20": {
+   "module": "sha256-VVJcPgNpJSnI8ZZgd4mtyO6xogfqEx+NnBwytJf35jY=",
+   "pom": "sha256-HOzt6DD+6ar1QulF/AQWZ1FYqlVgzGKYlcsvd3FBiTY="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/1.9.20/gradle81": {
+   "jar": "sha256-BJEPymUvjb6ASknI5ylxv2QdA82LRaBlukzhDGWE6qw="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/1.9.20": {
+   "module": "sha256-dyD4Rc/jGaoablsjOH5pIKNema5CGMoPb24H/RcTCTw=",
+   "pom": "sha256-bzukKj6YFwAoTJVhRu9NcWuJrb5dgDq5JVPewhY0QzA="
+  },
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/1.9.20": {
+   "jar": "sha256-ibYmCCiVMELjEKUlkqpbWV9fibZBzGo9OoFV75LYj/4=",
+   "pom": "sha256-l4D9xWeaTbGhcPpSEPVhzrKtRrb4Kchqwx/HjPkpbGU="
+  },
+  "org/jetbrains/kotlin#kotlin-native-utils/1.9.20": {
+   "jar": "sha256-sPkrySU6kH8M4oUyhkP+ijbCftSUtcWRnuCcKSbY6NI=",
+   "pom": "sha256-8+9ZeAaTG0DO7YHZG2nnzHp4Z+zO2S20S7/mEkd2xbw="
+  },
+  "org/jetbrains/kotlin#kotlin-project-model/1.9.20": {
+   "jar": "sha256-JhqbQOJA4lmsNZwWk4AC7MbAhDSlxuXlv/7iQqPFAhg=",
+   "pom": "sha256-4FhEBdW+70QKZrKQ1uTA3UPqll3DW3cMHqMmSofSczw="
+  },
+  "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
+   "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
+   "pom": "sha256-V5BVJCdKAK4CiqzMJyg/a8WSWpNKBGwcxdBsjuTW1ak="
+  },
+  "org/jetbrains/kotlin#kotlin-reflect/2.0.21": {
+   "jar": "sha256-OtL8rQwJ3cCSLeurRETWEhRLe0Zbdai7dYfiDd+v15k=",
+   "pom": "sha256-Aqt66rA8aPQBAwJuXpwnc2DLw2CBilsuNrmjqdjosEk="
+  },
+  "org/jetbrains/kotlin#kotlin-sam-with-receiver-compiler-plugin-embeddable/1.9.20": {
+   "jar": "sha256-02IXChzBUxYPDLIDjIRBEDS1bAVamzFvMsC3txaMoPI=",
+   "pom": "sha256-lo97qpSJb+esipLfy16Tfd22iSIJudwCJUNUugrXf2A="
+  },
+  "org/jetbrains/kotlin#kotlin-script-runtime/1.9.20": {
+   "jar": "sha256-ompiVqdvdmq4us20CbP4yUDZmXEqjoiGQlK2eNZrq54=",
+   "pom": "sha256-vNIn0pN0LFEaJLssVoItlfljivUTW5c+fNo+inZoZXk="
+  },
+  "org/jetbrains/kotlin#kotlin-scripting-common/1.9.20": {
+   "jar": "sha256-WqCEd8tz95J0E67Gg6SqOz+Z6HvgYwJVzml0UqGkLWU=",
+   "pom": "sha256-GH6fO3S9VqCDZJgYx7mkD4vCP2IBKwinvJnD+ohr/wM="
+  },
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/1.9.20": {
+   "jar": "sha256-IYHdDE1SxvaWrZ8Xk0IzeQ9NaCNLFBjWN2/aflw3TE4=",
+   "pom": "sha256-JmEo2/Q1466/7mU1fd4QLJ7ZKd/rCQHla+eMoUjFc/c="
+  },
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/1.9.20": {
+   "jar": "sha256-3Jq29pxZKtHx0uK5lLl1CdDuCUgL6mvHce7u8wceuBc=",
+   "pom": "sha256-bbowA+jK3LFJkt/xNOhmyrWQXquA4nAj3kHCY4WDgZg="
+  },
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/1.9.20": {
+   "jar": "sha256-gJ9zvdTdd2auHvLO2WiJbOnAPWpf5t5vZ5l3iFH3W9M=",
+   "pom": "sha256-v4gcbi/Go36p0J/+mMoHLfzajcgoj9ibJMrcYLFNt14="
+  },
+  "org/jetbrains/kotlin#kotlin-serialization/1.9.20": {
+   "module": "sha256-g+cQRmZ1bG9zDdNyklkDrB6GAzZxbbtQDOqKRorngPM=",
+   "pom": "sha256-RuUsxhN/FHQrSrm6LKMq6N3Nk7+7UyIa4Gp5tlYBUxo="
+  },
+  "org/jetbrains/kotlin#kotlin-serialization/1.9.20/gradle81": {
+   "jar": "sha256-M++267jf0raC/SlVZpb7F1WC6WFiZY77ZNf/3o5BHFw="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib/1.9.20": {
+   "jar": "sha256-KKNbzf9G2GT4DzRqYX5IYoSyCNFzeMQZAN+x3pWpDmw=",
+   "module": "sha256-3Mql0xVHD6s5IFAohru4Xy2myGECxl2cBEEFRO7bIBk=",
+   "pom": "sha256-43IWpzLI6Bqf0FtN2JLDDKwMrXtOP9ovlmP0jogHQcA="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib/2.0.21": {
+   "jar": "sha256-8xzFPxBafkjAk2g7vVQ3Vh0SM5IFE3dLRwgFZBvtvAk=",
+   "module": "sha256-gf1tGBASSH7jJG7/TiustktYxG5bWqcpcaTd8b0VQe0=",
+   "pom": "sha256-/LraTNLp85ZYKTVw72E3UjMdtp/R2tHKuqYFSEA+F9o="
+  },
+  "org/jetbrains/kotlin#kotlin-tooling-core/1.9.20": {
+   "jar": "sha256-iTjrl+NjINqj5vsqYP0qBbIy/0pVcXPFAZ8EW4gy2fQ=",
+   "pom": "sha256-c9r0kUA5KLFcSTCVeuABrPBPazpLwo/kqld37wlwntY="
+  },
+  "org/jetbrains/kotlin#kotlin-util-io/1.9.20": {
+   "jar": "sha256-x0/aqunXn98DMn7oc4JR4CSySyTYtTd6GkKaw7f3LMo=",
+   "pom": "sha256-rbH0NbMLIlY6oK5X0/Y5YkWYhIennq+uOOZnb9ggKok="
+  },
+  "org/jetbrains/kotlin#kotlin-util-klib/1.9.20": {
+   "jar": "sha256-xFPv4noGMtFhUb/fAIShK4zAGf0ss0LiuIkqzM5OkbI=",
+   "pom": "sha256-Vuv6PpLwCiXzwL/tyaYxCV4oYsj/m6WY+T5pGkCe7c0="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.5.0": {
+   "jar": "sha256-eNbMcTX4TWkv83Uvz9H6G74JQNffcGUuTx6u7Ax4r7s=",
+   "module": "sha256-yIXdAoEHbFhDgm3jF+PLzcPYhZ2+71OuHPrNG5xg+W4=",
+   "pom": "sha256-U2IuA3eN+EQPwBIgGjW7S9/kAWTv7GErvvze7LL/wqs="
+  },
+  "org/jflac#jflac-codec/1.5.2": {
+   "jar": "sha256-Nr7Jnp0VnN10GdTCdVFpdgDLjWWlI9ygCLL4V0/5egw=",
+   "pom": "sha256-KdX1tVBu9s7v2SeK/x7cqh1pNkZ2Blcfv/nBz/6pC7I="
+  },
+  "org/jflac#jflac-parent/1.5.2": {
+   "pom": "sha256-lhfmYNE1tmhvfzikWKpruix4qiDTiqgMovur+azxU6w="
+  },
+  "org/junit#junit-bom/5.10.0": {
+   "module": "sha256-6z7mEnYIAQaUqJgFbnQH0RcpYAOrpfXbgB30MLmIf88=",
+   "pom": "sha256-4AbdiJT5/Ht1/DK7Ev5e2L5lZn1bRU+Z4uC4xbuNMLM="
+  },
+  "org/junit#junit-bom/5.10.1": {
+   "module": "sha256-IbCvz//i7LN3D16wCuehn+rulOdx+jkYFzhQ2ueAZ7c=",
+   "pom": "sha256-IcSwKG9LIAaVd/9LIJeKhcEArIpGtvHIZy+6qzN7w/I="
+  },
+  "org/junit#junit-bom/5.10.3": {
+   "module": "sha256-qnlAydaDEuOdiaZShaqa9F8U2PQ02FDujZPbalbRZ7s=",
+   "pom": "sha256-EJN9RMQlmEy4c5Il00cS4aMUVkHKk6w/fvGG+iX2urw="
+  },
+  "org/junit#junit-bom/5.11.4": {
+   "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
+   "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
+  },
+  "org/junit#junit-bom/5.13.1": {
+   "module": "sha256-M8B6uXJHkKblhZugfWkResUwQ5ckVFqBxBeeMnLHXeg=",
+   "pom": "sha256-+mhFHqgwVy7UP/5R11tqBfel5mWmAqUfSda+AgY6ZfM="
+  },
+  "org/lwjgl#lwjgl-bom/3.3.4": {
+   "module": "sha256-8H0iu3b7Fsh/pHIi3q0/ByPJxccxHgFSeIrMeZjciJ0=",
+   "pom": "sha256-DZr7L8wedW5hCZmbAhtVIbk5jGchYMIM9HdHaPcTfBA="
+  },
+  "org/lwjgl#lwjgl-glfw/3.3.3": {
+   "jar": "sha256-vtx1f9KxslUUbbJrdLnL0fz1ZEuJtHsQT6chx0FgQlk=",
+   "pom": "sha256-fJuPWGrEz36esvNnrphUzK7i2Nf2LiOHxJ0sGvrtirM="
+  },
+  "org/lwjgl#lwjgl-glfw/3.3.3/natives-linux": {
+   "jar": "sha256-uDBgYrF3QfNCaQiHUUIfGsIaWXv7vQxsYSJjAc3nRLg="
+  },
+  "org/lwjgl#lwjgl-glfw/3.3.3/natives-linux-arm32": {
+   "jar": "sha256-3Z1NZxT8k1nUfdoNR8HYyLvkmQG393wj/Kepyb/CmFg="
+  },
+  "org/lwjgl#lwjgl-glfw/3.3.3/natives-linux-arm64": {
+   "jar": "sha256-zGE5yD95nQ4UhOpMIByM5tV8jHokSlIXEWqAax60F5s="
+  },
+  "org/lwjgl#lwjgl-glfw/3.3.3/natives-macos": {
+   "jar": "sha256-qJtVNirsnlo7vRNkYBu4WxR9trrmiJHKmiMtbPstVew="
+  },
+  "org/lwjgl#lwjgl-glfw/3.3.3/natives-macos-arm64": {
+   "jar": "sha256-uUUdZ7wXyQb7goKlUi8liwIvMFaeC2LaAB1ZChe0Xhk="
+  },
+  "org/lwjgl#lwjgl-glfw/3.3.3/natives-windows": {
+   "jar": "sha256-mBVbRR38b1hQid7HehL5wFeJxNzrjaRy+dMIFgEBpw0="
+  },
+  "org/lwjgl#lwjgl-glfw/3.3.3/natives-windows-x86": {
+   "jar": "sha256-lkZVXUBfDSo6lXa1BvV8FjKvZPaaiuWMsESK4EqceCQ="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.3.3": {
+   "jar": "sha256-6Z4xJp5meKS/xi7yTFCkgcAcvdAEhh7Omlm6EnaMZRY=",
+   "pom": "sha256-IJuMfX+cGXLVyNX5zhmjUW/5BxRD0N+Khm2hNDvS46k="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.3.3/natives-linux": {
+   "jar": "sha256-TkoT1wFdQmBbvPfvn66tRt6sZAnkN3qO1K6oFfFGNLM="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.3.3/natives-linux-arm32": {
+   "jar": "sha256-5IM/wmIeLnMCBXPmKZcJIPHNHfmE/hyc7bszSNzDeG8="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.3.3/natives-linux-arm64": {
+   "jar": "sha256-44PVJBwNR/QBKnU+C//+Ra/DDQBiGbm9iQN1ahA3ibU="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.3.3/natives-macos": {
+   "jar": "sha256-ICTapcaqQHhmQUi3OQ+4sjHyNw6g4X1AeJTbp+nlZOw="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.3.3/natives-macos-arm64": {
+   "jar": "sha256-Y5Vuokb/ZKqpzg4dbjzK1obPv5N9H81suNX0T2OCFgw="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.3.3/natives-windows": {
+   "jar": "sha256-mUnI5JmYvQyHjYQohAEfE4PihRAFCR4LK897dnG4SOs="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.3.3/natives-windows-x86": {
+   "jar": "sha256-2bTgbiqEIFWD+wVEDSI4OFqRywGgYN2x03YiOuIl8Uo="
+  },
+  "org/lwjgl#lwjgl-openal/3.3.3": {
+   "jar": "sha256-rg6Cdnys8Ikh9Xj7qdhHU93rAM6toFEKK0qIK+KPv5U=",
+   "pom": "sha256-f6aiEbvk5FuCmHU31kN6e1KUM07TrBbLhElV70PV5w8="
+  },
+  "org/lwjgl#lwjgl-openal/3.3.3/natives-linux": {
+   "jar": "sha256-kDD+2SinHqwv30zhZDzE7HJNhxDjtDe9znUL3J6YKyo="
+  },
+  "org/lwjgl#lwjgl-openal/3.3.3/natives-linux-arm32": {
+   "jar": "sha256-xyXRfh5GJsf0O29NCKRnSW4JECXnHxn0+x8xN8Tabmc="
+  },
+  "org/lwjgl#lwjgl-openal/3.3.3/natives-linux-arm64": {
+   "jar": "sha256-q/OSSHs1h9qJtlUlAAjfSjYKL9Xh7gCr1h9/UpFSBaE="
+  },
+  "org/lwjgl#lwjgl-openal/3.3.3/natives-macos": {
+   "jar": "sha256-gmSuMqyfQTxPRQGGPF9udXam/avcXQUtMoG7rMM3fx0="
+  },
+  "org/lwjgl#lwjgl-openal/3.3.3/natives-macos-arm64": {
+   "jar": "sha256-OZJGOhao3xn2MRewiD6tDtko3U3wF/VbXk4St6JwSJo="
+  },
+  "org/lwjgl#lwjgl-openal/3.3.3/natives-windows": {
+   "jar": "sha256-49p8PbJcgduNQl7x49v6FQALBA1mnwCLCBPJQzOslsg="
+  },
+  "org/lwjgl#lwjgl-openal/3.3.3/natives-windows-x86": {
+   "jar": "sha256-hSyk42sf390++2zkLwi30PlXsExLz714BXsMeZ85kjE="
+  },
+  "org/lwjgl#lwjgl-opengl/3.3.3": {
+   "jar": "sha256-UGLadQ5ffsieJ+i2e31A+oxLFokBWeNfgoEWzmyOyh4=",
+   "pom": "sha256-RDkltWQq0xjUnfrpe66c3QnkkCWzAqlLAQf8iIm+bN0="
+  },
+  "org/lwjgl#lwjgl-opengl/3.3.3/natives-linux": {
+   "jar": "sha256-2COpLGooELURLaME3MarzUyxAnBvdPfpNKIjzqIFElA="
+  },
+  "org/lwjgl#lwjgl-opengl/3.3.3/natives-linux-arm32": {
+   "jar": "sha256-BbGiXD+3Ipdao78siIQ3I9puEFmhktVo3e/AGkV/qkc="
+  },
+  "org/lwjgl#lwjgl-opengl/3.3.3/natives-linux-arm64": {
+   "jar": "sha256-Cyt1Mn1HRRY0EjNI1VUDrgPlFVGwyIea6QyOS04aT5w="
+  },
+  "org/lwjgl#lwjgl-opengl/3.3.3/natives-macos": {
+   "jar": "sha256-TBBz0OWumZZtDvHWp3lXWEdtJH2TD9xewYZeOMuEfM4="
+  },
+  "org/lwjgl#lwjgl-opengl/3.3.3/natives-macos-arm64": {
+   "jar": "sha256-8bPx3oP5c6uuOkvDLbWyKa5dVcyA27xffIQYEv4gtf4="
+  },
+  "org/lwjgl#lwjgl-opengl/3.3.3/natives-windows": {
+   "jar": "sha256-9F5fYFlrA7Lj2LmKEjyFXr0LUVTIFV3CpWuJDMyQdHc="
+  },
+  "org/lwjgl#lwjgl-opengl/3.3.3/natives-windows-x86": {
+   "jar": "sha256-nZnSA95OMShsrnU6HfuYE2fJNzTxlEZEunG+Uhs68sw="
+  },
+  "org/lwjgl#lwjgl-stb/3.3.3": {
+   "jar": "sha256-DP96pG6p1w/MIIVwFSk+qA+/Ia3Kw0YAyE2puBpEypM=",
+   "pom": "sha256-jR2kP3mIdcV5yokH95rk/D6tFVQl6pVVxvqqsT1Q5J0="
+  },
+  "org/lwjgl#lwjgl-stb/3.3.3/natives-linux": {
+   "jar": "sha256-xEiQaN3G3ESxAwcZQ/gBotB2Y01LdNtHCSf4SjCCGeE="
+  },
+  "org/lwjgl#lwjgl-stb/3.3.3/natives-linux-arm32": {
+   "jar": "sha256-/WYDpBauUJJiAxV7ajQOiPX60GyAjvQcsDUBcTn+Lzw="
+  },
+  "org/lwjgl#lwjgl-stb/3.3.3/natives-linux-arm64": {
+   "jar": "sha256-F/DPG45SLuprS5fBkHCznlT1+H7YT7iVhXR+QPkF4ds="
+  },
+  "org/lwjgl#lwjgl-stb/3.3.3/natives-macos": {
+   "jar": "sha256-MpN6NS20usPpKqG72uKYipWOS5B6tbVXdky6gtsgupc="
+  },
+  "org/lwjgl#lwjgl-stb/3.3.3/natives-macos-arm64": {
+   "jar": "sha256-sfZYdf2d3SgJe+YHYCniuPq168FibiHO92FhHfynFcI="
+  },
+  "org/lwjgl#lwjgl-stb/3.3.3/natives-windows": {
+   "jar": "sha256-0Sq4Zv4RaekkrFtNa7d2eueEKp/IZSeYaCwAabtz/PI="
+  },
+  "org/lwjgl#lwjgl-stb/3.3.3/natives-windows-x86": {
+   "jar": "sha256-RkJORUWXM7JsSnsN0mlSCctpONr6OpASxqVoLJSixA4="
+  },
+  "org/lwjgl#lwjgl/3.3.3": {
+   "jar": "sha256-3Jx7LUjoOW1oiV+JAv+gHkYlPeRN/pJ1M/8JRX6/7sQ=",
+   "pom": "sha256-gx1Gb8AWKUUrRhNzEeFYI8CWx9b66VKYxke5+/XWgfQ="
+  },
+  "org/lwjgl#lwjgl/3.3.3/natives-linux": {
+   "jar": "sha256-5mNzjFGaBvbWWYgvqOTgmvfxDpIZKe5cxUp1h/Yu1Mk="
+  },
+  "org/lwjgl#lwjgl/3.3.3/natives-linux-arm32": {
+   "jar": "sha256-cNP3SNRawTWDKplV6lGcpv7Tqn0dR+tnR8uHk2hGyUE="
+  },
+  "org/lwjgl#lwjgl/3.3.3/natives-linux-arm64": {
+   "jar": "sha256-OXp5pdiQcobUAY0CbLw3NYxTu7aqvDoVNPGf8jt/hVg="
+  },
+  "org/lwjgl#lwjgl/3.3.3/natives-macos": {
+   "jar": "sha256-ApTuTi3X72vvr/r8C7maKom3YHC1zYMC89dWJLZ4bQM="
+  },
+  "org/lwjgl#lwjgl/3.3.3/natives-macos-arm64": {
+   "jar": "sha256-UKycoJ5Z8FHcrPTcCyFF6ekW5qsUYzt1aUIxv+WTFKg="
+  },
+  "org/lwjgl#lwjgl/3.3.3/natives-windows": {
+   "jar": "sha256-XuY6GRh+/lu4dH/ST3sTJX2zSN9a1kEROjaV5D8hOVk="
+  },
+  "org/lwjgl#lwjgl/3.3.3/natives-windows-x86": {
+   "jar": "sha256-IqIjOCYlVOteEzyEQd7u2shNoILrO6yE0DLaT682l0k="
+  },
+  "org/mockito#mockito-bom/4.11.0": {
+   "pom": "sha256-2FMadGyYj39o7V8YjN6pRQBq6pk+xd+eUk4NJ9YUkdo="
+  },
+  "org/ow2#ow2/1.5.1": {
+   "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
+  },
+  "org/ow2/asm#asm-commons/9.8": {
+   "jar": "sha256-MwGhwctMWfzFKSZI2sHXxa7UwPBn376IhzuM3+d0BPQ=",
+   "pom": "sha256-95PnjwH3A3F9CUcuVs3yEv4piXDIguIRbo5Un7bRQMI="
+  },
+  "org/ow2/asm#asm-tree/9.8": {
+   "jar": "sha256-FLeIDLfIXu0QHicQQy/D/7gydVMqaolNxMQJXUmtWfE=",
+   "pom": "sha256-cUnn+qDhkSlvh5ru2SCciULTmPBpjSzKGpxijy4qj3c="
+  },
+  "org/ow2/asm#asm/9.8": {
+   "jar": "sha256-h26raoPa7K1cpn65/KuwY8l7WuuM8fynqYns3hdSIFE=",
+   "pom": "sha256-wTZ8O7OD12Gef3l+ON91E4hfLu8ErntZCPaCImV7W6o="
+  },
+  "org/slf4j#slf4j-api/2.0.17": {
+   "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
+   "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
+  },
+  "org/slf4j#slf4j-bom/2.0.17": {
+   "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
+  },
+  "org/slf4j#slf4j-jdk14/2.0.17": {
+   "jar": "sha256-6tJcGxX1nbH7VVK3b+Y95BZPDfQAJNGSh7dd7OR6074=",
+   "pom": "sha256-Ks89xz60MdoC5UqFUK7IueHSh0JzkKkEpslGUA8acRQ="
+  },
+  "org/slf4j#slf4j-parent/2.0.17": {
+   "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
+  },
+  "org/sonatype/oss#oss-parent/4": {
+   "pom": "sha256-xROZXPAZ2SE9T9pmZYmTeyvxvqXEzdM35hcOgLGEBu4="
+  },
+  "org/sonatype/oss#oss-parent/7": {
+   "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
+  },
+  "org/springframework#spring-framework-bom/5.3.39": {
+   "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
+   "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
+  },
+  "org/tukaani#xz/1.10": {
+   "jar": "sha256-lcY8GlWyLdZFOJCkGcwaZA95C799iugtseMK7++wiIg=",
+   "pom": "sha256-72CLg8O7bI4+azvqo4hCuhWWO0ZJXkr5GwdGyLdQ87k="
+  },
+  "org/twitter4j#twitter4j-core/4.0.4": {
+   "jar": "sha256-Tr6CucuVGTNWOoqTE4fcJLIdJlLSCRuZ/tqNBMwKeBY=",
+   "pom": "sha256-ncn391y6tdIJquZqrC19QwGKhiH/gDPZfzg1C2psyyg="
+  },
+  "org/vafer#jdependency/2.13": {
+   "jar": "sha256-FFxghksjansSllUNMaSap1rWEpWBOO4NRxufywu+3T4=",
+   "pom": "sha256-3Ip1HRudXz2imiihDmKF62+3Q/TW46MleRsZX9B4eXs="
+  },
+  "org/xerial#sqlite-jdbc/3.42.0.0": {
+   "jar": "sha256-UxdNdgh7tzzCnbnAJ2b7kh/X/GUveVLzYJ4AGOPdXe0=",
+   "pom": "sha256-Kb8f5eciUyt5sfoltKs4pIXZhKnhZ/20WN9Ohuvo6aE="
+  }
+ }
+}
diff --git a/pkgs/games/beatoraja/lr2oraja-endlessdream/update.sh b/pkgs/games/beatoraja/lr2oraja-endlessdream/update.sh
new file mode 100755
index 000000000000..59e357bdce78
--- /dev/null
+++ b/pkgs/games/beatoraja/lr2oraja-endlessdream/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -euo pipefail
+
+package=lr2oraja-endlessdream
+
+repo=$(nix-instantiate --eval -A $package.src.owner --json | jq -r .)/$(nix-instantiate --eval -A $package.src.repo --json | jq -r .)
+response=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "https://api.github.com/repos/$repo/commits?per_page=1")
+rev=$(echo "$response" | jq -r '.[0].sha')
+date=$(echo "$response" | jq -r '.[0].commit.committer.date' | cut -c1-10)
+release=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "https://api.github.com/repos/$repo/releases?per_page=1" | jq -r '.[0].tag_name')
+if [[ $release == null ]]; then release=0; fi
+if [[ $release == v* ]]; then release=${release#v}; fi
+if [[ $release == build* ]]; then release=${release#build}; fi
+update-source-version $package $release-unstable-$date --rev=$rev
diff --git a/pkgs/games/beatoraja/lr2oraja/default.nix b/pkgs/games/beatoraja/lr2oraja/default.nix
new file mode 100644
index 000000000000..5ed546353839
--- /dev/null
+++ b/pkgs/games/beatoraja/lr2oraja/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchFromGitHub,
+  ant,
+  stripJavaArchivesHook,
+  jdk,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "lr2oraja";
+
+  version = "11611350155";
+
+  src = fetchFromGitHub {
+    owner = "wcko87";
+    repo = "lr2oraja";
+    tag = "build${finalAttrs.version}";
+    hash = "sha256-an7SEp4m0dyfI9iiZU/Tw4cVu2hkVxG9O4YIyF2vBhg=";
+  };
+
+  nativeBuildInputs = [
+    ant
+    jdk
+    stripJavaArchivesHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    ant create_run_jar
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/beatoraja
+    install -Dm644 build/beatoraja.jar $out/share/beatoraja/beatoraja.jar
+    cp -ar folder skin defaultsound font random $out/share/beatoraja
+
+    # otherwise the game cannot load the font; upstream bug???
+    ln -s $out/share/beatoraja/font/* -t $out/share/beatoraja/skin/default
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=build(\\d+)" ];
+    attrPath = "lr2oraja.unwrapped";
+  };
+
+  meta = {
+    description = "beatoraja but compiled using LR2 judges and gauges";
+    homepage = "https://github.com/exch-bms2/beatoraja";
+    changelog = "https://github.com/wcko87/lr2oraja/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "x86_64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+      binaryNativeCode
+    ];
+  };
+})
diff --git a/pkgs/games/beatoraja/minir/default.nix b/pkgs/games/beatoraja/minir/default.nix
new file mode 100644
index 000000000000..fd915d8c670e
--- /dev/null
+++ b/pkgs/games/beatoraja/minir/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchzip,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "minir";
+  version = "600";
+
+  src = fetchzip {
+    url = "https://drive.usercontent.google.com/download?export=download&confirm=t&id=1wYVNufrfiVAWUkYTVdGl0Q0PqrhkHZBo";
+    extension = "zip";
+    stripRoot = false;
+    hash = "sha256-ByvYbjRJ4wh3UPR7/yQ+pMOHmyotmOwoNvEylER5Kr4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 minir-${finalAttrs.version}.jar $out/share/beatoraja/ir/minir.jar
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "IR designed for beatoraja";
+    homepage = "https://www.gaftalk.com/minir";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+  };
+})
diff --git a/pkgs/games/beatoraja/minir/update.sh b/pkgs/games/beatoraja/minir/update.sh
new file mode 100755
index 000000000000..8113f0c64191
--- /dev/null
+++ b/pkgs/games/beatoraja/minir/update.sh
@@ -0,0 +1,11 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+set -euo pipefail
+
+package=beatoraja.pkgs.minir
+
+indexjs=$(curl -sL "https://www.gaftalk.com$(curl -sL 'https://www.gaftalk.com/minir' | grep -oE '/minir/assets/index-.+\.js' | head -n 1)")
+fileId=$(echo "$indexjs" | sed -nE 's|.*https://drive.google.com/open\?id=([^"]+).*|\1|p')
+version=$(echo "$indexjs" | sed -nE 's|.*minir-([0-9]+).*|\1|p' | sort | tail -n 1)
+update-source-version $package $version --url="https://drive.google.com/uc?export=download&confirm=t&id=$fileId"
diff --git a/pkgs/games/beatoraja/modernchic/default.nix b/pkgs/games/beatoraja/modernchic/default.nix
new file mode 100644
index 000000000000..724d9dbb45bb
--- /dev/null
+++ b/pkgs/games/beatoraja/modernchic/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "modernchic";
+  version = "4.6.0";
+
+  src = fetchzip {
+    url = "https://drive.usercontent.google.com/download?export=download&confirm=t&id=1GiZ1EDb_BdHFUXgqkHBzmkjYiQv3YLEx";
+    extension = "zip";
+    hash = "sha256-AJH1xVNb2s/BEBBu01qV8tyJctBftqJ4wG7H5NlGTIw=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/beatoraja/skin/ModernChic
+    cp -r * $out/share/beatoraja/skin/ModernChic
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "ModernChic skin for beatoraja";
+    homepage = "https://www.kasacontent.com/tag/modernchic";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/games/beatoraja/modernchic/update.sh b/pkgs/games/beatoraja/modernchic/update.sh
new file mode 100755
index 000000000000..abc1b7161444
--- /dev/null
+++ b/pkgs/games/beatoraja/modernchic/update.sh
@@ -0,0 +1,14 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl nodejs common-updater-scripts
+
+set -euo pipefail
+
+package=beatoraja.pkgs.modernchic
+
+read -d '' -r id name < <(curl -sL 'https://drive.google.com/drive/folders/1OZYZ09n1XKIcStIW9LboYlVR659vtxg6' \
+  | sed -nE "s|.*window\\['_DRIVE_ivd'] = '([^']+)'.*|\1|p" \
+  | sed 's|\\/|/|g' | sed 's|\\x|\\u00|g' | sed 's|"|\\"|g' | sed 's|.*|"&"|' \
+  | jq -r . | jq -r '.[0] | .[] | select(.[3] == "application/x-zip-compressed") | (.[0], .[2])') || true
+update-source-version $package \
+  "$(echo "$name" | grep -oE '[0-9]+' | sed 's/./&./g; s/.$//')" \
+  --url="https://drive.usercontent.google.com/download?export=download&confirm=t&id=$id"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13bbd539c786..964abb1c05c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11106,6 +11106,13 @@ with pkgs;
 
   ### GAMES
 
+  inherit (callPackage ../games/beatoraja { })
+    beatoraja
+    beatoraja-bin
+    lr2oraja
+    lr2oraja-endlessdream
+    ;
+
   inherit (callPackages ../games/fteqw { })
     fteqw
     fteqw-dedicated
