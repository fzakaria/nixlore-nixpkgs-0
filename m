From: "Ivy Pierlot" <ivyp@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] karabiner-dk: init at 6.2.0
Date: Sun, 21 Sep 2025 07:03:01 +0000
Message-ID: <444872.patch.f3b50077a64a@nixpkgs.nixlore.dev>
In-Reply-To: <444872@nixpkgs.nixlore.dev>
References: <444872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444872/commits/f3b50077a64a542f9be4bbe72aca51a599618652
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is used specifically by karabiner-elements which does package it
with it, however, other programs such as kanata and kmonad may use
different versions than the one bundled with karabiner-elements

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/by-name/ka/karabiner-dk/package.nix | 48 ++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ka/karabiner-dk/package.nix

diff --git a/pkgs/by-name/ka/karabiner-dk/package.nix b/pkgs/by-name/ka/karabiner-dk/package.nix
new file mode 100644
index 000000000000..1a296619d4aa
--- /dev/null
+++ b/pkgs/by-name/ka/karabiner-dk/package.nix
@@ -0,0 +1,48 @@
+{
+  cpio,
+  xar,
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  driver-version ? null,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "karabiner-driverkit-virtualhiddevice";
+  version = if driver-version != null then driver-version else "6.2.0";
+
+  src = fetchFromGitHub {
+    owner = "pqrs-org";
+    repo = "Karabiner-DriverKit-VirtualHIDDevice";
+    tag = "v6.2.0";
+    sha256 = "sha256-Gw40F9gB+9sDg8swiOCfpCbc1gNHR0NbISOEJmpkWz8=";
+  };
+  nativeBuildInputs = [
+    cpio
+    xar
+  ];
+  unpackPhase = ''
+    runHook preUnpack
+    xar -xf $src/dist/Karabiner-DriverKit-VirtualHIDDevice-${finalAttrs.version}.pkg
+    zcat Payload | cpio -i
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -R ./Applications ./Library $out
+    find $out -name '._embedded.provisionprofile' | xargs rm
+    runHook postInstall
+  '';
+  dontFixup = true;
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    changelog = "https://github.com/pqrs-org/Karabiner-DriverKit-VirtualHIDDevice/releases/tag/v${finalAttrs.version}";
+    description = "Implements a virtual keyboard and virtual mouse using DriverKit on macOS";
+    homepage = "https://karabiner-elements.pqrs.org/";
+    maintainers = with lib.maintainers; [ auscyber ];
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.darwin;
+  };
+})
