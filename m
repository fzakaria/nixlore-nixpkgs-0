From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkroot-utils: init at 0.5.3
Date: Mon, 29 Jun 2026 16:24:10 +0000
Message-ID: <536717.patch.2974b4a36587@nixpkgs.nixlore.dev>
In-Reply-To: <536717@nixpkgs.nixlore.dev>
References: <536717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536717/commits/2974b4a36587e74ca22afa5c5ad16b7e0bb924d9
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 0.5.3 uses separate FIFOs for tests so they can no longer
interleave during concurrent execution and should be consistent now.

Co-authored-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/mk/mkroot-utils/package.nix | 49 ++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/mk/mkroot-utils/package.nix

diff --git a/pkgs/by-name/mk/mkroot-utils/package.nix b/pkgs/by-name/mk/mkroot-utils/package.nix
new file mode 100644
index 000000000000..dcc13d4285a5
--- /dev/null
+++ b/pkgs/by-name/mk/mkroot-utils/package.nix
@@ -0,0 +1,49 @@
+{
+  busybox,
+  cmake,
+  fakeroot,
+  fetchFromGitLab,
+  gitUpdater,
+  lib,
+  python3,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mkroot-utils";
+  version = "0.5.3";
+
+  src = fetchFromGitLab {
+    owner = "arpa2";
+    repo = "mkroot-utils";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BT0OSK6QzxCegj8cXQcBbdfxoj+GxfGfDkyry0JN4Jo=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  prePatch = ''
+    substituteInPlace CMakeLists.txt flash/flash.c pico/picoget.c --replace-fail '/bin/ash' '${lib.getExe' busybox "ash"}'
+    patchShebangs test
+  '';
+
+  nativeCheckInputs = [ fakeroot ];
+
+  doCheck = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Simple utilities to extend RunC and \"mkroot\"";
+    homepage = "https://gitlab.com/arpa2/mkroot-utils";
+    license = lib.licenses.bsd2;
+    teams = with lib.teams; [ ngi ];
+  };
+})
