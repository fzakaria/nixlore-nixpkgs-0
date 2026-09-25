From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bouncy-ball-3d: init at 1.0
Date: Fri, 25 Sep 2026 10:53:23 +0000
Message-ID: <566806.patch.e1d3287186b2@nixpkgs.nixlore.dev>
In-Reply-To: <566806@nixpkgs.nixlore.dev>
References: <566806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566806/commits/e1d3287186b2b8d9dbfb6a490394ee003776f645
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/bo/bouncy-ball-3d/package.nix | 43 ++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/bo/bouncy-ball-3d/package.nix

diff --git a/pkgs/by-name/bo/bouncy-ball-3d/package.nix b/pkgs/by-name/bo/bouncy-ball-3d/package.nix
new file mode 100644
index 000000000000..323b6dd39daf
--- /dev/null
+++ b/pkgs/by-name/bo/bouncy-ball-3d/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  kdePackages,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bouncy-ball-3d";
+  version = "1.0";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "hein";
+    repo = "bouncy-ball-3d";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Cg09baVO1ycGZIzx7SpIEYvtrW0LbGYMXnOaQZmDy34=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = with kdePackages; [
+    kpackage
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    export QT_PLUGIN_PATH="${kdePackages.libplasma}/lib/qt-6/plugins''${QT_PLUGIN_PATH:+:$QT_PLUGIN_PATH}"
+    kpackagetool6 --type Plasma/Applet --install package --packageroot $out/share/plasma/plasmoids
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Glossy, squishy 3D ball for the Plasma desktop";
+    homepage = "https://store.kde.org/p/2373730/";
+    changelog = "https://invent.kde.org/hein/bouncy-ball-3d/-/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    platforms = lib.platforms.linux;
+  };
+})
