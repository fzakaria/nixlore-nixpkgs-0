From: "Sebastian August Snoer" <ssnoer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prismlauncher-theme-oreui: init at 1.0
Date: Thu, 18 Jun 2026 12:21:26 +0000
Message-ID: <532960.patch.72db1d22e17f@nixpkgs.nixlore.dev>
In-Reply-To: <532960@nixpkgs.nixlore.dev>
References: <532960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532960/commits/72db1d22e17f92a2c68abe129c1f266eb7a2957a
X-GitHub-Login: ssnoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prismlauncher-theme-oreui/package.nix  | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/pr/prismlauncher-theme-oreui/package.nix

diff --git a/pkgs/by-name/pr/prismlauncher-theme-oreui/package.nix b/pkgs/by-name/pr/prismlauncher-theme-oreui/package.nix
new file mode 100644
index 000000000000..c3242fcd4d4c
--- /dev/null
+++ b/pkgs/by-name/pr/prismlauncher-theme-oreui/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  prismlauncher,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "prismlauncher-theme-oreui";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "ninsent";
+    repo = "Ore-UI-theme-pack";
+    tag = "${version}";
+    hash = "sha256-wkbqrPrDZjVZ0S/3125YPajqoyGccISZ6l5tVk0+Rvs=";
+  };
+
+  strictDeps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/PrismLauncher/iconthemes
+    cp -r "Ore UI - Icon Pack" "$out/share/PrismLauncher/iconthemes/"
+
+    mkdir $out/share/PrismLauncher/themes
+    cp -r "Ore UI - Dark Amethyst" "$out/share/PrismLauncher/themes/"
+    cp -r "Ore UI - Dark Diamond" "$out/share/PrismLauncher/themes/"
+    cp -r "Ore UI - Dark Emerald" "$out/share/PrismLauncher/themes/"
+    cp -r "Ore UI - Light Amethyst" "$out/share/PrismLauncher/themes/"
+    cp -r "Ore UI - Dark Diamond" "$out/share/PrismLauncher/themes/"
+    cp -r "Ore UI - Dark Emerald" "$out/share/PrismLauncher/themes/"
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (prismlauncher.meta) platforms;
+    description = "Minecraft Bedrock inspired Ore UI theme for Prism Launcher.";
+    longDescription = ''
+      PrismLauncher theme and icon theme insipired by Minecraft Bedrock Ore UI.
+    '';
+    homepage = "https://github.com/ninsent/Ore-UI-theme-pack";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ssnoer ];
+  };
+}
