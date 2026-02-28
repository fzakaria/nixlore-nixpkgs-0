From: "Liam" <119797945+liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] colorfuldarkglobal6-kde: init at 0-unstable-2026-01-29
Date: Sat, 28 Feb 2026 14:36:29 +0000
Message-ID: <495221.patch.429d6cb7f2de@nixpkgs.nixlore.dev>
In-Reply-To: <495221@nixpkgs.nixlore.dev>
References: <495221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495221/commits/429d6cb7f2dec09c7c88806802b72fca169525d5
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/colorfuldarkglobal6-kde/package.nix    | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/co/colorfuldarkglobal6-kde/package.nix

diff --git a/pkgs/by-name/co/colorfuldarkglobal6-kde/package.nix b/pkgs/by-name/co/colorfuldarkglobal6-kde/package.nix
new file mode 100644
index 000000000000..0fb62c7f69a0
--- /dev/null
+++ b/pkgs/by-name/co/colorfuldarkglobal6-kde/package.nix
@@ -0,0 +1,44 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  lib,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "colorfuldarkglobal6-kde";
+  version = "0-unstable-2026-01-29";
+
+  src = fetchFromGitHub {
+    owner = "L4ki";
+    repo = "Colorful-Plasma-Themes";
+    rev = "67fe0058dc44c3b86898fee1c930d718fcc834dc";
+    hash = "sha256-bC4uAHnR4xZ50nEmG4Xyr0APvgL2r0BMD6b4a8UJbD0=";
+  };
+
+  installPhase = ''
+    mkdir -p "$out/share/plasma/desktoptheme/Colorful-Dark-Global-6"
+    mkdir -p "$out/share/aurorae/themes/Colorful-Dark-6"
+    mkdir -p "$out/share/color-schemes"
+    mkdir -p "$out/share/konsole"
+    mkdir -p "$out/share/icons/Colorful-Dark-6"
+
+    cp -rd "Colorful Global Themes/Colorful-Dark-Global-6"/* -t "$out/share/plasma/desktoptheme/Colorful-Dark-Global-6/"
+
+    cp -rd "Colorful Window Decorations/Colorful-Blur-Dark-Aurorae-6" -t "$out/share/aurorae/themes/"
+    cp -rd "Colorful Window Decorations/Colorful-Dark-Aurorae-6" -t "$out/share/aurorae/themes/"
+    cp -rd "Colorful Window Decorations/Colorful-Dark-Color-Aurorae-6" -t "$out/share/aurorae/themes/"
+
+    cp -rd "Colorful Konsole Color Schemes"/* -t "$out/share/konsole"
+
+    cp -rd "Colorful Color Schemes"/* -t "$out/share/color-schemes/"
+    cp -rd "Colorful Icons Themes/Colorful-Dark-Icons" -t "$out/share/icons/"
+  '';
+
+  meta = {
+    description = "Port of the Colorful-Dark-Global-6 theme for Plasma";
+    homepage = "https://github.com/L4ki/Colorful-Plasma-Themes/";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.liamthexpl0rer ];
+    platforms = lib.platforms.all;
+  };
+}
