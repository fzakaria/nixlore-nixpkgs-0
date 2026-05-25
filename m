From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dustracing2d: init at 2.2.0
Date: Mon, 25 May 2026 15:05:36 +0000
Message-ID: <524055.patch.dc9479162bc0@nixpkgs.nixlore.dev>
In-Reply-To: <524055@nixpkgs.nixlore.dev>
References: <524055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524055/commits/dc9479162bc0f3adcb190b35c3dcd3f611f285c5
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dustracing2d/package.nix | 64 ++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/du/dustracing2d/package.nix

diff --git a/pkgs/by-name/du/dustracing2d/package.nix b/pkgs/by-name/du/dustracing2d/package.nix
new file mode 100644
index 000000000000..6576222888cb
--- /dev/null
+++ b/pkgs/by-name/du/dustracing2d/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  qt6Packages,
+  openal,
+  libvorbis,
+  libogg,
+  libGL,
+  libGLU,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dustracing2d";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "juzzlin";
+    repo = "DustRacing2D";
+    tag = finalAttrs.version;
+    hash = "sha256-1+oKSO0pjUBgnlM9J2BB7Xyqbk8liebzUqxKY5M82qg=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6Packages.wrapQtAppsHook
+    qt6Packages.qttools
+  ];
+
+  buildInputs = [
+    qt6Packages.qtbase
+    qt6Packages.qtsvg
+    qt6Packages.qtwayland
+    openal
+    libvorbis
+    libogg
+    libGL
+    libGLU
+  ];
+
+  cmakeFlags = [
+    "-DReleaseBuild=ON"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Top-down 2D racing game with split-screen multiplayer";
+    homepage = "https://juzzlin.github.io/DustRacing2D/index.html";
+    downloadPage = "https://github.com/juzzlin/DustRacing2D";
+    changelog = "https://github.com/juzzlin/DustRacing2D/releases/tag/${finalAttrs.version}";
+    mainProgram = "dustrac-game";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
