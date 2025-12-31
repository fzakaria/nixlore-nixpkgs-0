From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] li-ri: init at 3.1.6
Date: Wed, 31 Dec 2025 23:34:45 +0000
Message-ID: <475737.patch.cab2deb8cda4@nixpkgs.nixlore.dev>
In-Reply-To: <475737@nixpkgs.nixlore.dev>
References: <475737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475737/commits/cab2deb8cda470728b764ae6dc2629b0c74a01c3
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/li/li-ri/package.nix | 58 +++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/li/li-ri/package.nix

diff --git a/pkgs/by-name/li/li-ri/package.nix b/pkgs/by-name/li/li-ri/package.nix
new file mode 100644
index 000000000000..a678f57b5621
--- /dev/null
+++ b/pkgs/by-name/li/li-ri/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  ninja,
+  SDL2,
+  SDL2_mixer,
+  simpleini,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "li-ri";
+  version = "3.1.6";
+
+  src = fetchFromGitHub {
+    owner = "petitlapin";
+    repo = "Li-Ri";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Dw4r0tRUBNQfJzKZI9R51ansRyg9rztBOXjcvjSgJic=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+  buildInputs = [
+    SDL2
+    SDL2_mixer
+    simpleini
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_SIMPLEINI" true)
+    (lib.cmakeFeature "LIRI_DATA_DIR" "${placeholder "out"}/share/Li-ri/")
+  ];
+
+  meta = {
+    homepage = "https://github.com/petitlapin/Li-Ri";
+    description = "Drive a toy wood engine and collect all the coaches to win";
+    maintainers = with lib.maintainers; [
+      jcumming
+      marcin-serwin
+    ];
+    platforms = with lib.platforms; linux;
+    license = with lib.licenses; [
+      # Code
+      gpl2Only
+      # or
+      gpl3Only
+
+      # Metadata
+      cc0
+    ];
+    mainProgram = "Li-ri";
+  };
+})
