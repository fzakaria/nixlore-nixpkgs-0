From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux-arctis-manager: init at 2.4.1
Date: Sat, 13 Jun 2026 13:01:40 +0000
Message-ID: <531359.patch.dd86aaa72d25@nixpkgs.nixlore.dev>
In-Reply-To: <531359@nixpkgs.nixlore.dev>
References: <531359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531359/commits/dd86aaa72d258428ed75a1d24b3b0946c7cd9dea
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/linux-arctis-manager/package.nix       | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/li/linux-arctis-manager/package.nix

diff --git a/pkgs/by-name/li/linux-arctis-manager/package.nix b/pkgs/by-name/li/linux-arctis-manager/package.nix
new file mode 100644
index 000000000000..cab247c1a5f6
--- /dev/null
+++ b/pkgs/by-name/li/linux-arctis-manager/package.nix
@@ -0,0 +1,80 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  rustPlatform,
+  udevCheckHook,
+  lib,
+}:
+
+let
+  uv-build = python3Packages.uv-build.overrideAttrs (old: rec {
+    pname = "uv-build";
+    version = "0.10.9";
+    src = fetchFromGitHub {
+      owner = "astral-sh";
+      repo = "uv";
+      tag = version;
+      hash = "sha256-IAbewFab4X21SYqhjfxfWI9LsNSNVMIChbNc3j3EJQA=";
+    };
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit pname version src;
+      hash = "sha256-LqrHze1MVaWq31Td/EGDeJCG+hRmPOSV1t7+ayQorlA=";
+    };
+  });
+in
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "linux-arctis-manager";
+  version = "2.4.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "elegos";
+    repo = "Linux-Arctis-Manager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wrhuHB2/Hz6jAMLT5VzTqNHa5djtDjljMmkcmlNrMGU=";
+  };
+
+  pyproject = true;
+
+  nativeBuildInputs = [
+    udevCheckHook
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    dbus-next
+    pulsectl
+    pyside6
+    pyudev
+    pyusb
+    ruamel-yaml
+  ];
+
+  build-system = [
+    uv-build
+  ];
+
+  postInstall = ''
+    $out/bin/lam-cli udev write-rules --force --rules-path ./91-steelseries-arctis.rules
+    install -Dm444 -t $out/etc/udev/rules.d ./91-steelseries-arctis.rules
+
+    mkdir -p $out/share/{applications,icons}
+    cp $src/src/linux_arctis_manager/desktop/* $out/share/applications/.
+    cp $src/src/linux_arctis_manager/gui/images/steelseries_logo.svg $out/share/icons/.
+
+    # Remove as this is only required for setup (desktop files, udev rules)
+    rm -rf $out/bin/lam-cli
+  '';
+
+  meta = {
+    description = "An open-source replacement for SteelSeries GG, to manage your Arctis headset on Linux!";
+    homepage = "https://github.com/elegos/Linux-Arctis-Manager";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "lam-gui";
+    maintainers = with lib.maintainers; [
+      Svenum
+    ];
+    platforms = lib.platforms.linux;
+  };
+
+})
