From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmeters: init at 0-unstable-2025-12-15
Date: Tue, 25 Nov 2025 23:41:23 +0000
Message-ID: <465089.patch.d9ed9e336ee5@nixpkgs.nixlore.dev>
In-Reply-To: <465089@nixpkgs.nixlore.dev>
References: <465089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465089/commits/d9ed9e336ee59fcd53f287835f04999f3cdc10c8
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmeters/package.nix | 62 ++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/op/openmeters/package.nix

diff --git a/pkgs/by-name/op/openmeters/package.nix b/pkgs/by-name/op/openmeters/package.nix
new file mode 100644
index 000000000000..959d7b780b25
--- /dev/null
+++ b/pkgs/by-name/op/openmeters/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  makeWrapper,
+  pkg-config,
+  pipewire,
+  wayland,
+  fontconfig,
+  freetype,
+  libglvnd,
+  libxkbcommon,
+  xorg,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "openmeters";
+  version = "0-unstable-2025-12-15";
+
+  src = fetchFromGitHub {
+    owner = "httpsworldview";
+    repo = "openmeters";
+    rev = "701b22b40796e33b118719724a54be231144a5ac";
+    hash = "sha256-svsC0lxAnkVuyk6LZPyFSjeOL8H0yY3dRA37+K1e/xY=";
+  };
+
+  cargoHash = "sha256-jm/8FdJiVVh/PAyJiLA/KK4IaXi4gUBMGIKz/FL3KZ8=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    pipewire
+  ];
+
+  postFixup = ''
+    patchelf --add-rpath '${
+      lib.makeLibraryPath [
+        fontconfig
+        freetype
+        libglvnd
+        libxkbcommon
+        wayland
+        xorg.libX11
+        xorg.libXcursor
+        xorg.libXi
+        xorg.libXrandr
+      ]
+    }' $out/bin/openmeters
+  '';
+
+  meta = {
+    description = "Fast and simple audio metering/visualization program for Linux";
+    homepage = "https://github.com/httpsworldview/openmeters";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.bitbloxhub ];
+    platforms = lib.platforms.linux;
+    mainProgram = "openmeters";
+  };
+})
