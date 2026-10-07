From: "zirancumin" <zirancumin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pipemixer: init at 0.5.1
Date: Wed, 07 Oct 2026 14:58:23 +0000
Message-ID: <571355.patch.7cf9575066e5@nixpkgs.nixlore.dev>
In-Reply-To: <571355@nixpkgs.nixlore.dev>
References: <571355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571355/commits/7cf9575066e55123b0936fa7fe307af3d01d1d00
X-GitHub-Login: zirancumin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipemixer/package.nix | 44 +++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/pi/pipemixer/package.nix

diff --git a/pkgs/by-name/pi/pipemixer/package.nix b/pkgs/by-name/pi/pipemixer/package.nix
new file mode 100644
index 000000000000..4beff2396645
--- /dev/null
+++ b/pkgs/by-name/pi/pipemixer/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  meson,
+  ninja,
+  inih,
+  ncurses,
+  pipewire,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pipemixer";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "heather7283";
+    repo = "pipemixer";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-dVw8x9c3DFSL5eLbBOe7ExNzeKsj3xB5Spl516XFqTQ=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    inih
+    ncurses
+    pipewire
+  ];
+
+  meta = {
+    description = "A TUI volume control app for pipewire";
+    homepage = "https://github.com/heather7283/pipemixer";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "pipemixer";
+  };
+})
