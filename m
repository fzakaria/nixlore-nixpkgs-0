From: "Sebastian August Snoer" <ssnoer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fcitx5-sitelen-pona: init at 1.1.0
Date: Sat, 25 Apr 2026 23:48:42 +0000
Message-ID: <513522.patch.9c805854bcb7@nixpkgs.nixlore.dev>
In-Reply-To: <513522@nixpkgs.nixlore.dev>
References: <513522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513522/commits/9c805854bcb7ed7f33dbf85e147c1e896c5f106f
X-GitHub-Login: ssnoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds support for the logographic script "sitelen pona". The build method reflects the one found in the source repo in install.sh
---
 .../fc/fcitx5-sitelen-pona/package.nix        | 70 +++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix b/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix
new file mode 100644
index 000000000000..71bd5243e679
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  libime,
+  fcitx5,
+  qt6Packages,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fcitx5-sitelen-pona";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Toastberries";
+    repo = "fcitx5-sitelen-pona";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZLp/p5umewp1seXFPtMevVBXfoNwHXAojYl5jWHHsTU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ libime ];
+
+  buildInputs = [
+    fcitx5
+    qt6Packages.fcitx5-chinese-addons
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p fcitx5/table
+    for file in table_sources/*; do
+      libime_tabledict "$file" "fcitx5/table/$(basename "$file" .txt).dict"
+    done
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fcitx5
+    cp -r fcitx5/{inputmethod,punctuation,table} "$out/share/fcitx5/"
+
+    mkdir -p $out/share/icons/hicolor/scalable/status
+    for icon in icons/*; do
+      install -Dm644 "$icon" "$out/share/icons/hicolor/scalable/status/fcitx5-$(basename "$icon")"
+    done
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (fcitx5.meta) platforms;
+    description = "IME using Fcitx5 for writing toki pona's sitelen pona glyphs";
+    longDescription = ''
+      This tool is an IME using Fcitx5
+      With it, you can easily write toki pona's sitelen pona glyphs
+      Simply type your words in latin characters, and they'll be changed into sitelen pona
+    '';
+    homepage = "https://github.com/Toastberries/fcitx5-sitelen-pona";
+    changelog = "https://github.com/Toastberries/fcitx5-sitelen-pona/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ssnoer ];
+  };
+})
