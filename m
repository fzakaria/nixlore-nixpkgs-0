From: "David Larochette" <david@larochette.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] brother-pe-core: init at 0.4.2
Date: Tue, 17 Nov 2026 18:57:46 +0000
Message-ID: <589613.patch.59e314bbc568@nixpkgs.nixlore.dev>
In-Reply-To: <589613@nixpkgs.nixlore.dev>
References: <589613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589613/commits/59e314bbc568382859c19ca34e7468f5456abc84
X-GitHub-Login: dlarochette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-5
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01YHuDiyGuTuvVS78S5fmKsF
---
 pkgs/by-name/br/brother-pe-core/package.nix | 65 +++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/br/brother-pe-core/package.nix

diff --git a/pkgs/by-name/br/brother-pe-core/package.nix b/pkgs/by-name/br/brother-pe-core/package.nix
new file mode 100644
index 000000000000..72427085fa3f
--- /dev/null
+++ b/pkgs/by-name/br/brother-pe-core/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  pkg-config,
+  libusb1,
+  zlib,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "brother-pe-core";
+  version = "0.4.2";
+
+  src = fetchFromGitLab {
+    owner = "dlarochette";
+    repo = "brother-pe-core";
+    tag = finalAttrs.version;
+    hash = "sha256-+QQT8UTB47S6+93yGi5zREzD8XnlojQWbg13RwezX/g=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libusb1
+    zlib
+  ];
+
+  # Installs the udev rule under $out/lib/udev/rules.d, for services.udev.packages.
+  cmakeFlags = [ (lib.cmakeFeature "BROTHERPE_UDEV_RULES_DIR" "lib/udev/rules.d") ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Driver library for the Brother USB embroidery card writer and embroidery formats";
+    longDescription = ''
+      libbrother-pe drives the Brother USB embroidery card reader/writer
+      (04f9:2100, sold with PED-Basic and PE-Design): card writer protocol,
+      simulator, card image codec, embroidery pattern model and formats (PES,
+      PEC, DST, EXP, JEF, VP3, XXX, G-code, SVG), PNG rendering and G-code
+      streaming. The package also ships the udev rule that grants the local
+      session access to the reader; on NixOS, add this package to
+      services.udev.packages.
+    '';
+    homepage = "https://gitlab.com/dlarochette/brother-pe-core";
+    changelog = "https://gitlab.com/dlarochette/brother-pe-core/-/releases/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ dlarochette ];
+    platforms = lib.platforms.linux;
+  };
+})
