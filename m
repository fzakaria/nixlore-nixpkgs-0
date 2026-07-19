From: "Stepan Zolotuev" <poopenfarten@dismail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gradient-blue-theme: init at 48.6
Date: Sun, 19 Jul 2026 07:32:12 +0000
Message-ID: <543433.patch.181bb5ff0d04@nixpkgs.nixlore.dev>
In-Reply-To: <543433@nixpkgs.nixlore.dev>
References: <543433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543433/commits/181bb5ff0d047e5a441297de72d04b290eb98f8b
X-GitHub-Login: mansaliacom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gr/gradient-blue-theme/package.nix        | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/gr/gradient-blue-theme/package.nix

diff --git a/pkgs/by-name/gr/gradient-blue-theme/package.nix b/pkgs/by-name/gr/gradient-blue-theme/package.nix
new file mode 100644
index 000000000000..bdd6d3cb45be
--- /dev/null
+++ b/pkgs/by-name/gr/gradient-blue-theme/package.nix
@@ -0,0 +1,61 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  lib,
+  python3,
+  sassc,
+  elementary-xfce-icon-theme,
+  vanilla-dmz,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gradient-blue-theme";
+  version = "48.6";
+
+  src = fetchFromGitHub {
+    owner = "kanehekili";
+    repo = "Gradient-blue";
+    tag = "V${finalAttrs.version}";
+    hash = "sha256-xicdkunHqyBJ53f7kwqfwDahoJgLRnyod0KoR4vaFw8=";
+  };
+
+  nativeBuildInputs = [
+    python3
+    sassc
+  ];
+
+  buildInputs = [
+    elementary-xfce-icon-theme
+    vanilla-dmz
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    python3 packaging/build_all.py
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/themes
+
+    for variant in build/*; do
+      for tarball in $variant/*; do
+        tar -C $out/share/themes -xzf $tarball
+      done
+    done
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Multi-coloured skeuomorphic GTK2/3/4 theme with support for XFCE, Cinnamon and GNOME";
+    homepage = "https://www.gnome-look.org/p/1185760/";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ mansalia ];
+    platforms = lib.platforms.unix;
+  };
+})
