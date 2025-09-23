From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwmenu: init at 0.3.0
Date: Tue, 23 Sep 2025 05:05:28 +0000
Message-ID: <445414.patch.ba2472457b0b@nixpkgs.nixlore.dev>
In-Reply-To: <445414@nixpkgs.nixlore.dev>
References: <445414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445414/commits/ba2472457b0be19d6995395f27a230701d9e0cc0
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwmenu/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/pw/pwmenu/package.nix

diff --git a/pkgs/by-name/pw/pwmenu/package.nix b/pkgs/by-name/pw/pwmenu/package.nix
new file mode 100644
index 000000000000..3634c1bc92c8
--- /dev/null
+++ b/pkgs/by-name/pw/pwmenu/package.nix
@@ -0,0 +1,44 @@
+{
+  fetchFromGitHub,
+  lib,
+  pipewire,
+  pkg-config,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pwmenu";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "e-tho";
+    repo = "pwmenu";
+    tag = "v${version}";
+    hash = "sha256-Q02kOMC6oQ3fNyDWW9ztLgMs3wR4cA53/wmkbecTr/o=";
+  };
+
+  cargoHash = "sha256-jX4D4Xv2WYTcWnYO2cNsu7L9ppIw//Tkxl+Y7tflk+A=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    pipewire
+  ];
+
+  meta = {
+    homepage = "https://github.com/e-tho/pwmenu";
+    description = "Launcher-driven audio manager for Linux";
+    longDescription = ''
+      Use `pwmenu --launcher <launcher command>`
+      Supported launchers are: `dmenu`, `fuzzel`, `rofi`, `walker` and `custom` with `stdin`
+      for details refer to https://github.com/e-tho/pwmenu/blob/main/README.md#usage
+    '';
+    mainProgram = "pwmenu";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ vuimuich ];
+  };
+}
