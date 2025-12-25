From: "claymorwan" <claymorwan@fembois.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neuwaita-icon-theme: init at unstable-2025-12-04
Date: Thu, 25 Dec 2025 14:29:57 +0000
Message-ID: <474120.patch.7d2273a07719@nixpkgs.nixlore.dev>
In-Reply-To: <474120@nixpkgs.nixlore.dev>
References: <474120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474120/commits/7d2273a077194d54327bbfa9343c258f0afb10e7
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/neuwaita-icon-theme/package.nix        | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ne/neuwaita-icon-theme/package.nix

diff --git a/pkgs/by-name/ne/neuwaita-icon-theme/package.nix b/pkgs/by-name/ne/neuwaita-icon-theme/package.nix
new file mode 100644
index 000000000000..e9ec521081c6
--- /dev/null
+++ b/pkgs/by-name/ne/neuwaita-icon-theme/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  kdePackages,
+  hicolor-icon-theme,
+  gitUpdater,
+  color ? null,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "neuwaita-icon-theme";
+  version = "0-unstable-2025-12-04";
+
+  src = fetchFromGitHub {
+    owner = "RusticBard";
+    repo = "Neuwaita";
+    rev = "7c88c0de2107819fbb3c0228010957a3526ea0c2";
+    hash = "sha256-y24OlPeY3MK4Hfx/C7u/RBCU8LGH4u6sLEIdEgcnBe0=";
+  };
+
+  propagatedBuildInputs = [
+    kdePackages.breeze-icons
+    hicolor-icon-theme
+  ];
+
+  dontWrapQtApps = true;
+
+  dontDropIconThemeCache = true;
+
+  postPatch = ''
+    substituteInPlace ./change-color.sh \
+      --replace-fail "~/.local/share/icons/Neuwaita/Palette.txt" ./Neuwaita/Palette.txt \
+      --replace-fail "~/.local/share/icons/Neuwaita/scalable/places/folder.svg" $out/share/icons/Neuwaita/scalable/places/folder.svg \
+      --replace-fail "gsettings set org.gnome.desktop.interface icon-theme 'Hicolor'" \# \
+      --replace-fail "gsettings set org.gnome.desktop.interface icon-theme 'Neuwaita'" \#
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons/Neuwaita
+    cp -r ./scalable $out/share/icons/Neuwaita
+
+    ${lib.optionalString (color != null) "sh ./change-color.sh ${color}"}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Different take on adwaita theme";
+    homepage = "https://github.com/RusticBard/Neuwaita";
+    license = with lib.licenses; [ gpl3Only ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      claymorwan
+    ];
+  };
+})
