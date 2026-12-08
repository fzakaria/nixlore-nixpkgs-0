From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypriv: init at 0.1.0
Date: Tue, 08 Dec 2026 02:08:50 +0000
Message-ID: <599049.patch.49ff99c5594c@nixpkgs.nixlore.dev>
In-Reply-To: <599049@nixpkgs.nixlore.dev>
References: <599049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599049/commits/49ff99c5594c6d9c845fc30a46cbb7db4cc22b45
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-6.2)
---
 pkgs/by-name/hy/hypriv/package.nix | 70 ++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/hy/hypriv/package.nix

diff --git a/pkgs/by-name/hy/hypriv/package.nix b/pkgs/by-name/hy/hypriv/package.nix
new file mode 100644
index 000000000000..a314cff0499b
--- /dev/null
+++ b/pkgs/by-name/hy/hypriv/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  exiv2,
+  hyprtoolkit,
+  hyprutils,
+  libdrm,
+  pixman,
+  libxkbcommon,
+  gtest,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hypriv";
+  version = "0.1.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "hypriv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NDQ74egJeOFm6TRMbR7Ca5Pk1XLmxKB6hY/LgpzDuDA=";
+  };
+
+  # Allow running tests in Release builds.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "set(BUILD_TESTING OFF)" ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    exiv2
+    hyprtoolkit
+    hyprutils
+    libdrm
+    pixman
+    libxkbcommon
+  ];
+
+  checkInputs = [ gtest ];
+
+  doCheck = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "An image viewer written in hyprtoolkit";
+    homepage = "https://github.com/hyprwm/hypriv";
+    changelog = "https://github.com/hyprwm/hypriv/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ r1w1s1 ];
+    teams = [ lib.teams.hyprland ];
+    mainProgram = "hypriv";
+    platforms = lib.platforms.linux;
+  };
+})
