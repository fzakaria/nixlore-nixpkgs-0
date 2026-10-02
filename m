From: "The one with the braid" <info@braid.business>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] token2-fido-bridge: init at 0.1.4
Date: Fri, 02 Oct 2026 16:01:49 +0000
Message-ID: <569492.patch.c9047df72c10@nixpkgs.nixlore.dev>
In-Reply-To: <569492@nixpkgs.nixlore.dev>
References: <569492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569492/commits/c9047df72c10912ea879ff48dde99ab93508bcf7
X-GitHub-Login: TheOneWithTheBraid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: The one with the braid <info@braid.business>
---
 .../by-name/to/token2-fido-bridge/package.nix | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/to/token2-fido-bridge/package.nix

diff --git a/pkgs/by-name/to/token2-fido-bridge/package.nix b/pkgs/by-name/to/token2-fido-bridge/package.nix
new file mode 100644
index 000000000000..9723ab3b24d2
--- /dev/null
+++ b/pkgs/by-name/to/token2-fido-bridge/package.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  kmod,
+  pkg-config,
+  pcsclite,
+  nix-update-script,
+  pname ? "token2-fido-bridge",
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname;
+  version = "0.1.4";
+
+  outputs = [
+    "out"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "token2";
+    repo = "token2-fido-bridge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1Csl1bU5vdzNFbJKEXfAG3BVGhaPbZBvdoGDQ477omc=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "/usr/lib/systemd/system" "$out/lib/systemd/system" \
+      --replace-fail "/usr/lib/udev/rules.d" "$out/lib/udev/rules.d" \
+      --replace-fail "/usr/lib/modules-load.d" "$out/lib/modules-load.d"
+    substituteInPlace packaging/token2-fido-bridge.service \
+      --replace-fail "/sbin/modprobe" "${lib.makeBinPath [ kmod ]}/modprobe" \
+      --replace-fail "/usr/bin/token2-fido-bridge" "$out/bin/token2-fido-bridge"
+  '';
+
+  separateDebugInfo = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildFeatures = [ "systemd" ];
+  buildInputs = [
+    pcsclite
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "use smartcards as FIDO2/WebAuthn keys (PC/SC to USB-HID bridge)";
+    homepage = "https://github.com/token2/token2-fido-bridge";
+    changelog = "https://github.com/token2/token2-fido-bridge/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "token2-fido-bridge";
+    maintainers = [ lib.maintainers.TheOneWithTheBraid ];
+    platforms = lib.platforms.linux;
+  };
+})
