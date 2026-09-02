From: "Itzik" <itzik@koyfman.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyper-headset: init at 1.10.1
Date: Wed, 02 Sep 2026 17:16:15 +0000
Message-ID: <559213.patch.03cd9ddc4e3b@nixpkgs.nixlore.dev>
In-Reply-To: <559213@nixpkgs.nixlore.dev>
References: <559213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559213/commits/03cd9ddc4e3b83b462d3977bada2635a8f81bac2
X-GitHub-Login: koyfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (claude-opus-5)
---
 pkgs/by-name/hy/hyper-headset/package.nix | 83 +++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyper-headset/package.nix

diff --git a/pkgs/by-name/hy/hyper-headset/package.nix b/pkgs/by-name/hy/hyper-headset/package.nix
new file mode 100644
index 000000000000..f80f84ccddab
--- /dev/null
+++ b/pkgs/by-name/hy/hyper-headset/package.nix
@@ -0,0 +1,83 @@
+{
+  dbus,
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  udev,
+  udevCheckHook,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hyper-headset";
+  version = "1.10.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "LennardKittner";
+    repo = "HyperHeadset";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NAuPEaB3DRafrg9yDkrcXEm8Ipa49yKB9uPnrlewiOQ=";
+  };
+
+  cargoHash = "sha256-SsQkhM5ydzSAojnBEpESnNgjVUSJYZXadLObd8wLc6g=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    dbus
+    udev
+  ];
+
+  buildFeatures = [ "eq-editor" ];
+
+  cargoBuildFlags = [
+    "--bin"
+    "hyper_headset"
+    "--bin"
+    "hyper_headset_cli"
+  ];
+
+  postPatch = ''
+    # Upstream grants a blanket MODE="0666" on the USB and hidraw nodes. Delegate
+    # to logind instead, so that only the locally logged in user is given access.
+    # The tag is consumed by systemd's 73-seat-late.rules, hence the rules are
+    # installed below under a name that sorts before it.
+    substituteInPlace 99-HyperHeadset.rules \
+      --replace-fail 'MODE="0666"' 'TAG+="uaccess"'
+  '';
+
+  postInstall = ''
+    install -Dm644 99-HyperHeadset.rules $out/lib/udev/rules.d/60-hyper-headset.rules
+    install -Dm644 hyper-headset.desktop -t $out/share/applications
+
+    for bin in hyper_headset hyper_headset_cli; do
+      wrapProgram $out/bin/$bin --set-default HYPERHEADSET_NO_AUTO_UDEV 1
+    done
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    udevCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI and tray application for monitoring and managing HyperX headsets";
+    homepage = "https://github.com/LennardKittner/HyperHeadset";
+    changelog = "https://github.com/LennardKittner/HyperHeadset/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ koyfm ];
+    mainProgram = "hyper_headset";
+    platforms = lib.platforms.linux;
+  };
+})
