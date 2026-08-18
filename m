From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] devolo-cockpit: init at 5.2.0.185
Date: Tue, 18 Aug 2026 23:19:43 +0000
Message-ID: <554109.patch.36f78834647b@nixpkgs.nixlore.dev>
In-Reply-To: <554109@nixpkgs.nixlore.dev>
References: <554109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554109/commits/36f78834647bd46ab605ea7b88a6654ce7f6e9ab
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                  |   1 +
 nixos/tests/devolo-cockpit.nix             |  31 +++++
 pkgs/by-name/de/devolo-cockpit/package.nix | 155 +++++++++++++++++++++
 pkgs/by-name/de/devolo-cockpit/sources.nix |  11 ++
 pkgs/by-name/de/devolo-cockpit/update.sh   |  32 +++++
 5 files changed, 230 insertions(+)
 create mode 100644 nixos/tests/devolo-cockpit.nix
 create mode 100644 pkgs/by-name/de/devolo-cockpit/package.nix
 create mode 100644 pkgs/by-name/de/devolo-cockpit/sources.nix
 create mode 100755 pkgs/by-name/de/devolo-cockpit/update.sh

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ef287a336832..29efcabfc2bf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -551,6 +551,7 @@ in
   dendrite = runTest ./matrix/dendrite.nix;
   dep-scan = runTest ./dep-scan.nix;
   dependency-track = runTest ./dependency-track.nix;
+  devolo-cockpit = runTest ./devolo-cockpit.nix;
   devpi-server = runTest ./devpi-server.nix;
   dex-oidc = runTest ./dex-oidc.nix;
   dictd = runTest ./dictd.nix;
diff --git a/nixos/tests/devolo-cockpit.nix b/nixos/tests/devolo-cockpit.nix
new file mode 100644
index 000000000000..25f52951f030
--- /dev/null
+++ b/nixos/tests/devolo-cockpit.nix
@@ -0,0 +1,31 @@
+{ pkgs, ... }:
+
+{
+  name = "devolo-cockpit";
+  meta.maintainers = with pkgs.lib.maintainers; [ malix ];
+
+  nodes.machine =
+    { ... }:
+    {
+      imports = [
+        ./common/user-account.nix
+        ./common/x11.nix
+      ];
+
+      services.xserver.enable = true;
+      test-support.displayManager.auto.user = "alice";
+
+      environment.systemPackages = [
+        pkgs.devolo-cockpit
+      ];
+    };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_x()
+
+    # Test that devolo-cockpit starts in the user desktop session
+    machine.succeed("su - alice -c 'devolo-cockpit' >&2 &")
+    machine.wait_until_succeeds("pgrep dlancockpit")
+  '';
+}
diff --git a/pkgs/by-name/de/devolo-cockpit/package.nix b/pkgs/by-name/de/devolo-cockpit/package.nix
new file mode 100644
index 000000000000..c6d488cc7c6b
--- /dev/null
+++ b/pkgs/by-name/de/devolo-cockpit/package.nix
@@ -0,0 +1,155 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  buildFHSEnv,
+  appimageTools,
+  dpkg,
+  unzip,
+  undmg,
+  makeBinaryWrapper,
+  writeShellScript,
+  nixosTests,
+}:
+
+let
+  pname = "devolo-cockpit";
+  sources = import ./sources.nix;
+  inherit (sources) version;
+
+  src = fetchurl (if stdenvNoCC.hostPlatform.isDarwin then sources.darwin else sources.linux);
+
+  meta = {
+    description = "Display and configure settings of your devolo dLAN/Magic devices";
+    homepage = "https://www.devolo.global/support/downloads/download/devolo-cockpit";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ malix ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    mainProgram = pname;
+  };
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests = lib.optionalAttrs stdenvNoCC.hostPlatform.isLinux {
+      nixos = nixosTests.devolo-cockpit;
+    };
+  };
+
+  darwin = stdenvNoCC.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      meta
+      passthru
+      ;
+
+    nativeBuildInputs = [
+      undmg
+      makeBinaryWrapper
+    ];
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/Applications $out/bin
+      tar -zxf "devolo Cockpit Installation.app/Contents/Resources/dlancockpit_osx.tgz" -C $out/
+      makeWrapper "$out/Applications/devolo/devolo Cockpit.app/Contents/MacOS/dLAN Cockpit" "$out/bin/devolo-cockpit"
+      runHook postInstall
+    '';
+  };
+
+  linux =
+    let
+      arch = if stdenvNoCC.hostPlatform.isx86_64 then "amd64" else "i386";
+
+      unwrapped = stdenvNoCC.mkDerivation {
+        pname = "${pname}-unwrapped";
+        inherit version src;
+
+        nativeBuildInputs = [
+          unzip
+          dpkg
+        ];
+
+        dontUnpack = true;
+
+        installPhase = ''
+          runHook preInstall
+          unzip $src
+          tail -n +$(( $(grep -a -m1 -n "HERE_BE_DRAG[O]NS" devolo-cockpit-v*.run | cut -d: -f1) + 1 )) devolo-cockpit-v*.run | tar -x
+          for deb in *_${arch}.deb; do dpkg -x "$deb" $out; done
+          cp -r $out/usr/* $out/
+          rm -rf $out/etc $out/usr $out/var
+          substituteInPlace $out/opt/devolo/dlancockpit/bin/dlancockpit-run.sh \
+            --replace-fail '.appdata/' '$HOME/.appdata/' \
+            --replace-fail '/opt/devolo/dlancockpit/bin/dlancockpit' 'setarch i686 /opt/devolo/dlancockpit/bin/dlancockpit'
+          substituteInPlace $out/share/applications/devolo-dlan-cockpit.desktop \
+            --replace-fail '/opt/devolo/dlancockpit/bin/dlancockpit-run.sh' 'devolo-cockpit'
+          runHook postInstall
+        '';
+      };
+      libxml2-compat =
+        p:
+        p.runCommandCC "libxml2-compat" { } ''
+          mkdir -p $out/lib
+          $CC -shared -fPIC -o $out/lib/libxml2.so.2 -x c - -Wl,--no-as-needed -L${p.libxml2.out}/lib -lxml2 << 'EOF'
+          int xmlLoadExtDtdDefaultValue = 0;
+          EOF
+        '';
+    in
+    buildFHSEnv {
+      inherit pname version meta;
+
+      multiArch = true;
+
+      nativeBuildInputs = [ makeBinaryWrapper ];
+
+      targetPkgs = pkgs: [
+        unwrapped
+        pkgs.dpkg
+      ];
+
+      profile = ''
+        export LD_LIBRARY_PATH=/lib32:/usr/lib32:$LD_LIBRARY_PATH
+      '';
+
+      multiPkgs =
+        pkgs:
+        with pkgs;
+        [
+          gtk2
+          gnome-themes-extra
+          libxslt
+          libxml2
+          (libxml2-compat pkgs)
+        ]
+        ++ appimageTools.defaultFhsEnvArgs.multiPkgs pkgs;
+
+      extraInstallCommands = ''
+        ln -s ${unwrapped}/share $out/share
+        rm -f $out/bin/devolonetsvc
+        makeWrapper $out/bin/devolo-cockpit $out/bin/devolonetsvc \
+          --add-flags "--daemon"
+      '';
+
+      runScript = writeShellScript "devolo-cockpit-launcher" ''
+        if [ "''${1:-}" = "--daemon" ] || [ "''${1:-}" = "devolonetsvc" ]; then
+          shift
+          exec devolonetsvc "$@"
+        else
+          exec /opt/devolo/dlancockpit/bin/dlancockpit-run.sh "$@"
+        fi
+      '';
+
+      passthru = passthru // {
+        inherit unwrapped;
+      };
+    };
+in
+if stdenvNoCC.hostPlatform.isDarwin then darwin else linux
diff --git a/pkgs/by-name/de/devolo-cockpit/sources.nix b/pkgs/by-name/de/devolo-cockpit/sources.nix
new file mode 100644
index 000000000000..170b90b723a3
--- /dev/null
+++ b/pkgs/by-name/de/devolo-cockpit/sources.nix
@@ -0,0 +1,11 @@
+{
+  version = "5.2.0.185";
+  darwin = {
+    url = "https://www.devolo.de/media/a2/c6/4d/1758704955/devolo-cockpit-v5-2-0-185.dmg";
+    hash = "sha256-dJIedSNjzX25mFTDmJWBP33o3MEz7/Sz9bsTvAeheU8=";
+  };
+  linux = {
+    url = "https://www.devolo.de/media/0a/fd/c7/1762522595/devolo-cockpit-v5-2-0-185-linux.zip";
+    hash = "sha256-BjNvH+cuh0Uf+Fq5upbSqQ4xXAjF4G8/iunl9NEcPHY=";
+  };
+}
diff --git a/pkgs/by-name/de/devolo-cockpit/update.sh b/pkgs/by-name/de/devolo-cockpit/update.sh
new file mode 100755
index 000000000000..a40ed0ad5558
--- /dev/null
+++ b/pkgs/by-name/de/devolo-cockpit/update.sh
@@ -0,0 +1,32 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix
+
+set -euo pipefail
+
+PACKAGE_DIR="$(realpath "$(dirname "$0")")"
+HTML="$(curl -sS https://www.devolo.com/en/software-downloads/cockpit)"
+
+LINUX_URL="$(echo "$HTML" | grep -o 'https://[^"]*devolo-cockpit[^"]*\.zip' | head -n1 | sed -E 's|https://[^/]+|https://www.devolo.de|; s|\?.*||')"
+DARWIN_URL="$(echo "$HTML" | grep -o 'https://[^"]*devolo-cockpit[^"]*\.dmg' | head -n1 | sed -E 's|https://[^/]+|https://www.devolo.de|; s|\?.*||')"
+
+LATEST_VERSION="$(echo "$LINUX_URL" | sed -E 's/.*devolo-cockpit-v([0-9-]+?)(-linux)?\.zip/\1/' | tr '-' '.')"
+CURRENT_VERSION="$(nix eval -f "$PACKAGE_DIR/sources.nix" --raw version || :)"
+
+if [[ "$CURRENT_VERSION" != "$LATEST_VERSION" ]] || [[ "${1:-}" == "--force" ]]; then
+  LINUX_HASH="$(nix store prefetch-file --json "$LINUX_URL" | jq -r .hash)"
+  DARWIN_HASH="$(nix store prefetch-file --json "$DARWIN_URL" | jq -r .hash)"
+
+  cat <<EOF > "$PACKAGE_DIR/sources.nix"
+{
+  version = "${LATEST_VERSION}";
+  darwin = {
+    url = "${DARWIN_URL}";
+    hash = "${DARWIN_HASH}";
+  };
+  linux = {
+    url = "${LINUX_URL}";
+    hash = "${LINUX_HASH}";
+  };
+}
+EOF
+fi
