From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meshtasticd: init at 2.6.11.25
Date: Wed, 26 Nov 2025 14:37:43 +0000
Message-ID: <465275.patch.c7a0cf6c369a@nixpkgs.nixlore.dev>
In-Reply-To: <465275@nixpkgs.nixlore.dev>
References: <465275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465275/commits/c7a0cf6c369a2d5246edccab848e64a8b6856e9c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshtasticd/package.nix | 88 +++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/me/meshtasticd/package.nix

diff --git a/pkgs/by-name/me/meshtasticd/package.nix b/pkgs/by-name/me/meshtasticd/package.nix
new file mode 100644
index 000000000000..ff15a311da20
--- /dev/null
+++ b/pkgs/by-name/me/meshtasticd/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  i2c-tools,
+  libX11,
+  libgpiod_1,
+  libinput,
+  libusb1,
+  libuv,
+  libxkbcommon,
+  udevCheckHook,
+  ulfius,
+  yaml-cpp,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "meshtasticd";
+  version = "2.6.11.25";
+
+  src = fetchurl {
+    url = "https://download.opensuse.org/repositories/network:/Meshtastic:/beta/Debian_12/amd64/meshtasticd_${finalAttrs.version}~obs60ec05e~beta_amd64.deb";
+    hash = "sha256-7JCv+1YgsCLwboGE/2f+8iyLLoUsKn3YdJ9Atnfj7Zw=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  strictDeps = true;
+
+  buildInputs = [
+    i2c-tools
+    libX11
+    libgpiod_1
+    libinput
+    libusb1
+    libuv
+    libxkbcommon
+    ulfius
+    yaml-cpp
+  ];
+
+  autoPatchelfIgnoreMissingDeps = [
+    "libyaml-cpp.so.0.7"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p {$out,$out/bin}
+    cp -r {usr,lib} $out/
+
+    patchelf --replace-needed libyaml-cpp.so.0.7 libyaml-cpp.so.0.8 $out/usr/bin/meshtasticd
+
+    ln -s $out/usr/bin/meshtasticd $out/bin/meshtasticd
+
+    substituteInPlace $out/lib/systemd/system/meshtasticd.service \
+      --replace-fail "/usr/bin/meshtasticd" "$out/bin/meshtasticd" \
+      --replace-fail 'User=meshtasticd' 'DynamicUser=yes' \
+      --replace-fail 'Group=meshtasticd' ""
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ udevCheckHook ];
+
+  meta = {
+    description = "Meshtastic daemon for communicating with Meshtastic devices";
+    longDescription = ''
+      This package has `udev` rules installed as part of the package.
+      Add `services.udev.packages = [ pkgs.meshtasticd ]` into your NixOS
+      configuration to enable them.
+    '';
+    homepage = "https://github.com/meshtastic/firmware";
+    mainProgram = "meshtasticd";
+    license = lib.licenses.gpl3Plus;
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
