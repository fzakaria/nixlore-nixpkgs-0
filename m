From: "zirancumin" <zirancumin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipemixer: init at 0.5.1
Date: Wed, 07 Oct 2026 15:20:49 +0000
Message-ID: <571366.patch.bd0ea759ddd7@nixpkgs.nixlore.dev>
In-Reply-To: <571366@nixpkgs.nixlore.dev>
References: <571366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571366/commits/bd0ea759ddd7a3e98ae9e67a68fe925f8d1a33b0
X-GitHub-Login: zirancumin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipemixer/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/pi/pipemixer/package.nix

diff --git a/pkgs/by-name/pi/pipemixer/package.nix b/pkgs/by-name/pi/pipemixer/package.nix
new file mode 100644
index 000000000000..5cc1d274808b
--- /dev/null
+++ b/pkgs/by-name/pi/pipemixer/package.nix
@@ -0,0 +1,47 @@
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
+  strictDeps = true;
+  __structuredAttrs = true;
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
