From: "MogelijksMathijs" <79464596+CouldBeMathijs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kwin-effect-geometry-change: init at 1.5.0
Date: Wed, 01 Apr 2026 07:40:43 +0000
Message-ID: <505631.patch.fbca260558d1@nixpkgs.nixlore.dev>
In-Reply-To: <505631@nixpkgs.nixlore.dev>
References: <505631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505631/commits/fbca260558d17e3192ed764abbe1ca1b170ce105
X-GitHub-Login: CouldBeMathijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kwin-effect-geometry-change/package.nix   | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/kw/kwin-effect-geometry-change/package.nix

diff --git a/pkgs/by-name/kw/kwin-effect-geometry-change/package.nix b/pkgs/by-name/kw/kwin-effect-geometry-change/package.nix
new file mode 100644
index 000000000000..4f00095dced8
--- /dev/null
+++ b/pkgs/by-name/kw/kwin-effect-geometry-change/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  kdePackages,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kwin-effect-geometry-change";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "peterfajdiga";
+    repo = "kwin4_effect_geometry_change";
+    tag = "v${lib.versions.majorMinor finalAttrs.version}";
+    hash = "sha256-p4FpqagR8Dxi+r9A8W5rGM5ybaBXP0gRKAuzigZ1lyA=";
+  };
+
+  nativeBuildInputs = [
+    kdePackages.kpackage
+    kdePackages.kwin
+  ];
+
+  dontBuild = true;
+
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    kpackagetool6 --type=KWin/Effect --install=./package --packageroot=$out/share/kwin/effects
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "KWin animation for windows moved or resized by programs or scripts";
+    homepage = "https://github.com/peterfajdiga/kwin4_effect_geometry_change";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ CouldBeMathijs ];
+  };
+})
