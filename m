From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] avd-fw: init at 0.1
Date: Wed, 11 Nov 2026 09:16:02 +0000
Message-ID: <586630.patch.57ef4b3015b2@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/57ef4b3015b2d887d685372da5c97a032cf778cc
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Yureka "yureka@cyberchaos.dev"
(cherry picked from commit d4bb58b6a6f2752a5944209428356057ce05a8b8)
---
 pkgs/by-name/av/avd-fw/package.nix | 46 ++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/av/avd-fw/package.nix

diff --git a/pkgs/by-name/av/avd-fw/package.nix b/pkgs/by-name/av/avd-fw/package.nix
new file mode 100644
index 000000000000..98bcc545c6ec
--- /dev/null
+++ b/pkgs/by-name/av/avd-fw/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  pkgsCross,
+  meson,
+  ninja,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "avd-fw";
+  version = "0.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "AsahiLinux";
+    repo = "avd-fw";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cq/gOgmbCg5IX0GSiS7Z5lBhpursB1Num8LSANw5fpI=";
+  };
+
+  nativeBuildInputs = [
+    pkgsCross.arm-embedded.stdenv.cc
+    ninja
+    meson
+  ];
+
+  mesonFlags = [
+    "--cross-file=arm-none-eabi-gcc.ini"
+    "--buildtype"
+    "release"
+  ];
+
+  meta = {
+    description = "Firmware for the Apple Video Decoder, found on M-Series Apple Silicon Devices";
+    homepage = "https://github.com/AsahiLinux/avd-fw";
+    license = lib.licenses.mit;
+    platforms = [ "aarch64-linux" ];
+    maintainers = with lib.maintainers; [
+      sempiternal-aurora
+      yuka
+    ];
+  };
+})
