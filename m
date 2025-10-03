From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prl-tools: 26.0.1-57243 -> 26.1.1-57288
Date: Fri, 03 Oct 2025 07:39:03 +0000
Message-ID: <448165.patch.cf2677a91807@nixpkgs.nixlore.dev>
In-Reply-To: <448165@nixpkgs.nixlore.dev>
References: <448165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448165/commits/cf2677a918075e1dd0a7f834b2b8a67fb0961501
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 .../virtualisation/parallels-guest.nix        |  18 +-
 pkgs/by-name/pr/prl-tools/package.nix         | 172 ++++++++++++++++
 pkgs/by-name/pr/prl-tools/update.sh           |  53 +++++
 pkgs/os-specific/linux/prl-tools/default.nix  | 194 ------------------
 pkgs/os-specific/linux/prl-tools/update.sh    |  53 -----
 pkgs/top-level/linux-kernels.nix              |   3 +-
 7 files changed, 231 insertions(+), 264 deletions(-)
 create mode 100644 pkgs/by-name/pr/prl-tools/package.nix
 create mode 100755 pkgs/by-name/pr/prl-tools/update.sh
 delete mode 100644 pkgs/os-specific/linux/prl-tools/default.nix
 delete mode 100755 pkgs/os-specific/linux/prl-tools/update.sh

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 0357e6fa5b66..bedd014d2cc9 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -361,3 +361,5 @@
 - `sparkleshare` has been removed as it no longer builds and has been abandoned upstream.
 
 - The `open-webui` package's postgres support have been moved to optional dependencies to comply with upstream changes in 0.6.26.
+
+- `prl-tools` has been moved out of `linuxPackages` because Parallels Guest Tools become driverless since 26.1.0.
diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
index 8d4d1851b45d..490a6beab3f6 100644
--- a/nixos/modules/virtualisation/parallels-guest.nix
+++ b/nixos/modules/virtualisation/parallels-guest.nix
@@ -1,6 +1,7 @@
 {
   config,
   lib,
+  pkgs,
   ...
 }:
 
@@ -27,20 +28,11 @@ in
         type = types.bool;
         default = false;
         description = ''
-          This enables Parallels Tools for Linux guests, along with provided
-          video, mouse and other hardware drivers.
+          This enables Parallels Tools for Linux guests.
         '';
       };
 
-      package = mkOption {
-        type = types.nullOr types.package;
-        default = config.boot.kernelPackages.prl-tools;
-        defaultText = "config.boot.kernelPackages.prl-tools";
-        example = literalExpression "config.boot.kernelPackages.prl-tools";
-        description = ''
-          Defines which package to use for prl-tools. Override to change the version.
-        '';
-      };
+      package = lib.mkPackageOption pkgs "prl-tools" { };
     };
 
   };
@@ -53,10 +45,6 @@ in
 
     boot.extraModulePackages = [ prl-tools ];
 
-    boot.kernelModules = [
-      "prl_tg"
-    ];
-
     services.timesyncd.enable = false;
 
     systemd.services.prltoolsd = {
diff --git a/pkgs/by-name/pr/prl-tools/package.nix b/pkgs/by-name/pr/prl-tools/package.nix
new file mode 100644
index 000000000000..7c78f14257bb
--- /dev/null
+++ b/pkgs/by-name/pr/prl-tools/package.nix
@@ -0,0 +1,172 @@
+{
+  autoPatchelfHook,
+  bash,
+  bbe,
+  coreutils,
+  cups,
+  dbus,
+  fetchurl,
+  fuse,
+  gawk,
+  glib,
+  lib,
+  makeWrapper,
+  netcat,
+  p7zip,
+  perl,
+  stdenv,
+  timetrap,
+  undmg,
+  util-linux,
+  wayland,
+  xorg,
+}:
+
+let
+  libPath = lib.concatStringsSep ":" [
+    "${glib.out}/lib"
+    "${xorg.libXrandr}/lib"
+    "${wayland.out}/lib"
+  ];
+  scriptPath = lib.concatStringsSep ":" [
+    "${bash}/bin"
+    "${coreutils}/bin"
+    "${cups}/sbin"
+    "${gawk}/bin"
+    "${netcat}/bin"
+    "${timetrap}/bin"
+    "${util-linux}/bin"
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prl-tools";
+  version = "26.1.1-57288";
+
+  # We download the full distribution to extract prl-tools-lin.iso from
+  # => ${dmg}/Parallels\ Desktop.app/Contents/Resources/Tools/prl-tools-lin.iso
+  src = fetchurl {
+    url = "https://download.parallels.com/desktop/v${lib.versions.major finalAttrs.version}/${finalAttrs.version}/ParallelsDesktop-${finalAttrs.version}.dmg";
+    hash = "sha256-11IyKI2oOffzSPTB65XksZI3PD9W2+0SPZIfpb0RLuU=";
+  };
+
+  hardeningDisable = [
+    "pic"
+    "format"
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    bbe
+    makeWrapper
+    p7zip
+    perl
+    undmg
+  ];
+
+  buildInputs = [
+    fuse
+    glib
+    xorg.libX11
+    xorg.libXcomposite
+    xorg.libXext
+    xorg.libXrandr
+    xorg.libXi
+    xorg.libXinerama
+  ];
+
+  runtimeDependencies = [
+    dbus
+    glib
+    xorg.libXrandr
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    undmg $src
+    export sourceRoot=prl-tools-build
+    7z x "Parallels Desktop.app/Contents/Resources/Tools/prl-tools-lin${lib.optionalString stdenv.hostPlatform.isAarch64 "-arm"}.iso" -o$sourceRoot
+    runHook postUnpack
+  '';
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    ( # tools
+      cd tools/tools${
+        if stdenv.hostPlatform.isAarch64 then
+          "-arm64"
+        else if stdenv.hostPlatform.isx86_64 then
+          "64"
+        else
+          "32"
+      }
+      mkdir -p $out/lib
+
+      # prltoolsd contains hardcoded /bin/bash path
+      # we're lucky because it uses only -c command
+      # => replace to /bin/sh
+      bbe -e "s:/bin/bash:/bin/sh\x00\x00:" -o bin/prltoolsd.tmp bin/prltoolsd
+      rm -f bin/prltoolsd
+      mv bin/prltoolsd.tmp bin/prltoolsd
+
+      # replace hardcoded /usr/bin/prl_fsd
+      substituteInPlace ../mount.fuse.prl_fsd \
+        --replace-fail "/usr/bin/prl_fsd" "$out/bin/prl_fsd"
+
+      # install binaries
+      for i in bin/* sbin/prl_nettool sbin/prl_snapshot; do
+        # also patch binaries to replace /usr/bin/XXX to XXX
+        # here a two possible cases:
+        # 1. it is uses as null terminated string and should be truncated by null;
+        # 2. it is uses inside shell script and should be truncated by space.
+        for p in bin/* sbin/prl_nettool sbin/prl_snapshot sbin/prlfsmountd; do
+          p=$(basename $p)
+          bbe -e "s:/usr/bin/$p\x00:./$p\x00\x00\x00\x00\x00\x00\x00\x00:" -o $i.tmp $i
+          bbe -e "s:/usr/sbin/$p\x00:./$p\x00\x00\x00\x00\x00\x00\x00\x00 :" -o $i $i.tmp
+          bbe -e "s:/usr/bin/$p:$p         :" -o $i.tmp $i
+          bbe -e "s:/usr/sbin/$p:$p          :" -o $i $i.tmp
+        done
+
+        install -Dm755 $i $out/$i
+      done
+
+      install -Dm755 ../../tools/mount.fuse.prl_fsd $out/sbin/mount.fuse.prl_fsd
+      install -Dm755 ../../tools/prlfsmountd.sh $out/sbin/prlfsmountd
+      install -Dm755 ../../tools/prlbinfmtconfig.sh $out/sbin/prlbinfmtconfig
+      for f in $out/bin/* $out/sbin/*; do
+        wrapProgram $f \
+          --prefix LD_LIBRARY_PATH ':' "${libPath}" \
+          --prefix PATH ':' "${scriptPath}"
+      done
+
+      for i in lib/libPrl*.0.0; do
+        cp $i $out/lib
+        ln -s $out/$i $out/''${i%.0.0}
+      done
+
+      substituteInPlace ../99prltoolsd-hibernate \
+        --replace-fail "/bin/bash" "${bash}/bin/bash"
+
+      mkdir -p $out/etc/pm/sleep.d
+      install -Dm644 ../99prltoolsd-hibernate $out/etc/pm/sleep.d
+    )
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "Parallels Tools for Linux guests";
+    homepage = "https://parallels.com";
+    license = licenses.unfree;
+    maintainers = with maintainers; [
+      wegank
+      codgician
+    ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/pr/prl-tools/update.sh b/pkgs/by-name/pr/prl-tools/update.sh
new file mode 100755
index 000000000000..cd2a9ff22b57
--- /dev/null
+++ b/pkgs/by-name/pr/prl-tools/update.sh
@@ -0,0 +1,53 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq libxml2
+
+set -eu -o pipefail
+
+nixpkgs="$(git rev-parse --show-toplevel)"
+path="$nixpkgs/pkgs/by-name/pr/prl-tools/default.nix"
+
+# Currently this script only supports Parallels 26
+# Please change the knowledge base url after each major release
+kb_url="https://kb.parallels.com/en/131014"
+content="$(curl -s "$kb_url")"
+
+# Extract all version/build pairs and select the latest (by semver, then build)
+# Prefer the article content; fallback to whole body text
+article_text="$(echo "$content" | xmllint --recover --html --xpath 'string(//div[@id="article-content"])' - 2>/dev/null || true)"
+if [[ -z "${article_text:-}" ]]; then
+  article_text="$(echo "$content" | xmllint --recover --html --xpath 'string(//body)' - 2>/dev/null || echo "$content")"
+fi
+
+# Find all "X.Y.Z (BUILD)" occurrences like "20.4.1 (55996)"
+mapfile -t candidates < <(echo "$article_text" \
+  | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+[[:space:]]*\(([0-9]+)\)' \
+  | sed -E 's/([0-9]+\.[0-9]+\.[0-9]+)[[:space:]]*\(([0-9]+)\)/\1 \2/' \
+  | sort -u)
+
+if [[ ${#candidates[@]} -eq 0 ]]; then
+  echo "Failed to extract any version from $kb_url" >&2
+  exit 1
+fi
+
+# Sort by version then build and pick the highest
+latest_pair="$(printf '%s\n' "${candidates[@]}" | sort -V -k1,1 -k2,2n | tail -n1)"
+latest_ver="$(awk '{print $1}' <<< "$latest_pair")"
+latest_build="$(awk '{print $2}' <<< "$latest_pair")"
+version="${latest_ver}-${latest_build}"
+echo "Found latest version: $version"
+
+# Extract and compare current version
+old_version="$(grep -o 'version = ".*"' "$path" | awk -F'"' '{print $2}')"
+if [[ "$old_version" > "$version" || "$old_version" == "$version" ]]; then
+    echo "Current version $old_version is up-to-date"
+    exit 0
+fi
+
+# Update version and hash
+major_version="$(echo "$version" | cut -d. -f1)"
+dmg_url="https://download.parallels.com/desktop/v${major_version}/${version}/ParallelsDesktop-${version}.dmg"
+sha256="$(nix store prefetch-file "$dmg_url" --json | jq -r '.hash')"
+sed -i -e "s,version = \"$old_version\",version = \"$version\"," \
+    -e "s,hash = \"sha256-.*\",hash = \"$sha256\"," "$path"
+
+echo "Updated linuxPackages_latest.prl-tools $old_version -> $version"
diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
deleted file mode 100644
index 1f9cf0e7651c..000000000000
--- a/pkgs/os-specific/linux/prl-tools/default.nix
+++ /dev/null
@@ -1,194 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  bbe,
-  makeWrapper,
-  p7zip,
-  perl,
-  undmg,
-  dbus-glib,
-  fuse,
-  glib,
-  xorg,
-  zlib,
-  kernel,
-  bash,
-  cups,
-  gawk,
-  netcat,
-  timetrap,
-  util-linux,
-  wayland,
-}:
-
-let
-  kernelVersion = kernel.modDirVersion;
-  kernelDir = "${kernel.dev}/lib/modules/${kernelVersion}";
-
-  libPath = lib.concatStringsSep ":" [
-    "${glib.out}/lib"
-    "${xorg.libXrandr}/lib"
-    "${wayland.out}/lib"
-  ];
-  scriptPath = lib.concatStringsSep ":" [
-    "${bash}/bin"
-    "${cups}/sbin"
-    "${gawk}/bin"
-    "${netcat}/bin"
-    "${timetrap}/bin"
-    "${util-linux}/bin"
-  ];
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "prl-tools";
-  version = "26.0.1-57243";
-
-  # We download the full distribution to extract prl-tools-lin.iso from
-  # => ${dmg}/Parallels\ Desktop.app/Contents/Resources/Tools/prl-tools-lin.iso
-  src = fetchurl {
-    url = "https://download.parallels.com/desktop/v${lib.versions.major finalAttrs.version}/${finalAttrs.version}/ParallelsDesktop-${finalAttrs.version}.dmg";
-    hash = "sha256-jAOP9g3JCKxOFyiDdYJvvM9ecGDbMuCARCEu4sE7Cfs=";
-  };
-
-  hardeningDisable = [
-    "pic"
-    "format"
-  ];
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    bbe
-    makeWrapper
-    p7zip
-    perl
-    undmg
-  ]
-  ++ kernel.moduleBuildDependencies;
-
-  buildInputs = [
-    dbus-glib
-    fuse
-    glib
-    xorg.libX11
-    xorg.libXcomposite
-    xorg.libXext
-    xorg.libXrandr
-    xorg.libXi
-    xorg.libXinerama
-    zlib
-  ];
-
-  runtimeDependencies = [
-    glib
-    xorg.libXrandr
-  ];
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    undmg $src
-    export sourceRoot=prl-tools-build
-    7z x "Parallels Desktop.app/Contents/Resources/Tools/prl-tools-lin${lib.optionalString stdenv.hostPlatform.isAarch64 "-arm"}.iso" -o$sourceRoot
-    ( cd $sourceRoot/kmods; tar -xaf prl_mod.tar.gz )
-
-    runHook postUnpack
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    ( # kernel modules
-      cd kmods
-      make -f Makefile.kmods \
-        KSRC=${kernelDir}/source \
-        HEADERS_CHECK_DIR=${kernelDir}/source \
-        KERNEL_DIR=${kernelDir}/build \
-        SRC=${kernelDir}/build \
-        KVER=${kernelVersion}
-    )
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    ( # kernel modules
-      cd kmods
-      mkdir -p $out/lib/modules/${kernelVersion}/extra
-      cp prl_tg/Toolgate/Guest/Linux/prl_tg/prl_tg.ko $out/lib/modules/${kernelVersion}/extra
-    )
-
-    ( # tools
-      cd tools/tools${
-        if stdenv.hostPlatform.isAarch64 then
-          "-arm64"
-        else if stdenv.hostPlatform.isx86_64 then
-          "64"
-        else
-          "32"
-      }
-      mkdir -p $out/lib
-
-      # prltoolsd contains hardcoded /bin/bash path
-      # we're lucky because it uses only -c command
-      # => replace to /bin/sh
-      bbe -e "s:/bin/bash:/bin/sh\x00\x00:" -o bin/prltoolsd.tmp bin/prltoolsd
-      rm -f bin/prltoolsd
-      mv bin/prltoolsd.tmp bin/prltoolsd
-
-      # install binaries
-      for i in bin/* sbin/prl_nettool sbin/prl_snapshot; do
-        # also patch binaries to replace /usr/bin/XXX to XXX
-        # here a two possible cases:
-        # 1. it is uses as null terminated string and should be truncated by null;
-        # 2. it is uses inside shell script and should be truncated by space.
-        for p in bin/* sbin/prl_nettool sbin/prl_snapshot sbin/prlfsmountd; do
-          p=$(basename $p)
-          bbe -e "s:/usr/bin/$p\x00:./$p\x00\x00\x00\x00\x00\x00\x00\x00:" -o $i.tmp $i
-          bbe -e "s:/usr/sbin/$p\x00:./$p\x00\x00\x00\x00\x00\x00\x00\x00 :" -o $i $i.tmp
-          bbe -e "s:/usr/bin/$p:$p         :" -o $i.tmp $i
-          bbe -e "s:/usr/sbin/$p:$p          :" -o $i $i.tmp
-        done
-
-        install -Dm755 $i $out/$i
-      done
-
-      install -Dm755 ../../tools/prlfsmountd.sh $out/sbin/prlfsmountd
-      install -Dm755 ../../tools/prlbinfmtconfig.sh $out/sbin/prlbinfmtconfig
-      for f in $out/bin/* $out/sbin/*; do
-        wrapProgram $f \
-          --prefix LD_LIBRARY_PATH ':' "${libPath}" \
-          --prefix PATH ':' "${scriptPath}"
-      done
-
-      for i in lib/libPrl*.0.0; do
-        cp $i $out/lib
-        ln -s $out/$i $out/''${i%.0.0}
-      done
-
-      substituteInPlace ../99prltoolsd-hibernate \
-        --replace "/bin/bash" "${bash}/bin/bash"
-
-      mkdir -p $out/etc/pm/sleep.d
-      install -Dm644 ../99prltoolsd-hibernate $out/etc/pm/sleep.d
-    )
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    description = "Parallels Tools for Linux guests";
-    homepage = "https://parallels.com";
-    license = licenses.unfree;
-    maintainers = with maintainers; [
-      wegank
-      codgician
-    ];
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/os-specific/linux/prl-tools/update.sh b/pkgs/os-specific/linux/prl-tools/update.sh
deleted file mode 100755
index c6999c494d01..000000000000
--- a/pkgs/os-specific/linux/prl-tools/update.sh
+++ /dev/null
@@ -1,53 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq libxml2
-
-set -eu -o pipefail
-
-nixpkgs="$(git rev-parse --show-toplevel)"
-path="$nixpkgs/pkgs/os-specific/linux/prl-tools/default.nix"
-
-# Currently this script only supports Parallels 26
-# Please change the knowledge base url after each major release
-kb_url="https://kb.parallels.com/en/131014"
-content="$(curl -s "$kb_url")"
-
-# Extract all version/build pairs and select the latest (by semver, then build)
-# Prefer the article content; fallback to whole body text
-article_text="$(echo "$content" | xmllint --recover --html --xpath 'string(//div[@id="article-content"])' - 2>/dev/null || true)"
-if [[ -z "${article_text:-}" ]]; then
-  article_text="$(echo "$content" | xmllint --recover --html --xpath 'string(//body)' - 2>/dev/null || echo "$content")"
-fi
-
-# Find all "X.Y.Z (BUILD)" occurrences like "20.4.1 (55996)"
-mapfile -t candidates < <(echo "$article_text" \
-  | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+[[:space:]]*\(([0-9]+)\)' \
-  | sed -E 's/([0-9]+\.[0-9]+\.[0-9]+)[[:space:]]*\(([0-9]+)\)/\1 \2/' \
-  | sort -u)
-
-if [[ ${#candidates[@]} -eq 0 ]]; then
-  echo "Failed to extract any version from $kb_url" >&2
-  exit 1
-fi
-
-# Sort by version then build and pick the highest
-latest_pair="$(printf '%s\n' "${candidates[@]}" | sort -V -k1,1 -k2,2n | tail -n1)"
-latest_ver="$(awk '{print $1}' <<< "$latest_pair")"
-latest_build="$(awk '{print $2}' <<< "$latest_pair")"
-version="${latest_ver}-${latest_build}"
-echo "Found latest version: $version"
-
-# Extract and compare current version
-old_version="$(grep -o 'version = ".*"' "$path" | awk -F'"' '{print $2}')"
-if [[ "$old_version" > "$version" || "$old_version" == "$version" ]]; then
-    echo "Current version $old_version is up-to-date"
-    exit 0
-fi
-
-# Update version and hash
-major_version="$(echo "$version" | cut -d. -f1)"
-dmg_url="https://download.parallels.com/desktop/v${major_version}/${version}/ParallelsDesktop-${version}.dmg"
-sha256="$(nix store prefetch-file "$dmg_url" --json | jq -r '.hash')"
-sed -i -e "s,version = \"$old_version\",version = \"$version\"," \
-    -e "s,hash = \"sha256-.*\",hash = \"$sha256\"," "$path"
-
-echo "Updated linuxPackages_latest.prl-tools $old_version -> $version"
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 9e76135f3b81..2bb279aea480 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -598,8 +598,6 @@ in
 
         netatop = callPackage ../os-specific/linux/netatop { };
 
-        prl-tools = callPackage ../os-specific/linux/prl-tools { };
-
         isgx = callPackage ../os-specific/linux/isgx { };
 
         rr-zen_workaround = callPackage ../development/tools/analysis/rr/zen_workaround.nix { };
@@ -731,6 +729,7 @@ in
         system76-scheduler = lib.warnOnInstantiate "kernelPackages.system76-scheduler is now pkgs.system76-scheduler" pkgs.system76-scheduler; # Added 2024-10-16
         tuxedo-keyboard = self.tuxedo-drivers; # Added 2024-09-28
         phc-intel = throw "phc-intel drivers are no longer supported by any kernel >=4.17"; # added 2025-07-18
+        prl-tools = throw "Parallel Tools no longer provide any kernel module, please use pkgs.prl-tools instead."; # added 2025-10-04
       }
     );
 
