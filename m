From: "MogelijksMathijs" <79464596+CouldBeMathijs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kwin-effect-geometry-change: init at 1.5.0
Date: Wed, 01 Apr 2026 08:08:57 +0000
Message-ID: <505637.patch.2614d7e1dad3@nixpkgs.nixlore.dev>
In-Reply-To: <505637@nixpkgs.nixlore.dev>
References: <505637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505637/commits/2614d7e1dad3172889a53d443903875017aa3028
X-GitHub-Login: CouldBeMathijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kwin-script-geometry-change/package.nix   | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/kw/kwin-script-geometry-change/package.nix

diff --git a/pkgs/by-name/kw/kwin-script-geometry-change/package.nix b/pkgs/by-name/kw/kwin-script-geometry-change/package.nix
new file mode 100644
index 000000000000..306e86165c02
--- /dev/null
+++ b/pkgs/by-name/kw/kwin-script-geometry-change/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  kdePackages,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kwin-effect-geometry-change";
+  version = "1.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "peterfajdiga";
+    repo = "kwin4_effect_geometry_change";
+    tag = "v${finalAttrs.version}";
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
+    maintainers = with lib.maintainers; [ couldbemathijs ];
+  };
+})
