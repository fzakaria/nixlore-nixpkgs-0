From: "David Mkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vxwm: init at 2.3-unstable-2026-08-08
Date: Tue, 25 Aug 2026 22:42:27 +0000
Message-ID: <556558.patch.281d51bf9886@nixpkgs.nixlore.dev>
In-Reply-To: <556558@nixpkgs.nixlore.dev>
References: <556558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556558/commits/281d51bf98862da385e6dbc1de04dcf3949c37d7
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vx/vxwm/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/vx/vxwm/package.nix

diff --git a/pkgs/by-name/vx/vxwm/package.nix b/pkgs/by-name/vx/vxwm/package.nix
new file mode 100644
index 000000000000..357bd81a087c
--- /dev/null
+++ b/pkgs/by-name/vx/vxwm/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  pkg-config,
+  libx11,
+  libxft,
+  libxinerama,
+  fontconfig,
+}:
+stdenv.mkDerivation {
+  pname = "vxwm";
+  version = "2.3-unstable-2026-08-08";
+
+  src = fetchFromCodeberg {
+    owner = "wh1tepearl";
+    repo = "vxwm";
+    rev = "e3c929a622f87a4463fd1feb99dd3faf3acd3f55";
+    hash = "sha256-W7BYpvU1oBfHN3QzZDvDhWVEQ4w/1hKRFdiDzpqfhJ8=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libx11
+    libxft
+    libxinerama
+    fontconfig
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "MANPREFIX=$(out)/share/man"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Versatile X Window Manager for X11 forked from dwm";
+    homepage = "https://codeberg.org/wh1tepearl/vxwm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dmkhitaryan ];
+    platforms = lib.platforms.linux;
+    mainProgram = "vxwm";
+  };
+}
