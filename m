From: "Bohdan Tkachenko" <bohdan@tkachenko.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-with-extensions: use the editor's iconName for the desktop icon
Date: Sat, 30 May 2026 18:30:50 +0000
Message-ID: <526069.patch.ed755b09ed10@nixpkgs.nixlore.dev>
In-Reply-To: <526069@nixpkgs.nixlore.dev>
References: <526069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526069/commits/ed755b09ed1044777cd8e3f06d373149e28c6d6a
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vscode-with-extensions` hardcoded the wrapped editor's icon basename to
`vs${executableName}`, the default value of `iconName` in the generic
builder. Editors that override `iconName` to something without the `vs`
prefix (code-cursor, windsurf, kiro, antigravity-ide) therefore ended up with a
dangling `vs<name>.png` pixmap symlink and no real icon, so their desktop
entry's `Icon=` resolved to nothing and launchers/docks showed a blank icon.

Expose `iconName` via passthru and have the wrapper link the real pixmap (with
a `vs${executableName}` fallback for editors built before this passthru
existed). Also carry over the themed `share/icons` tree, which the wrapper
previously dropped entirely.

Assisted-by: Claude Opus 4.8 (1M context)
---
 pkgs/applications/editors/vscode/generic.nix         |  1 +
 pkgs/applications/editors/vscode/with-extensions.nix | 12 +++++++++++-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 7f1b627c5ef0..281ec3346cd5 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -188,6 +188,7 @@ stdenv.mkDerivation (
     passthru = {
       inherit
         executableName
+        iconName
         longName
         tests
         updateScript
diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
index c5794101e123..c942f64b43e2 100644
--- a/pkgs/applications/editors/vscode/with-extensions.nix
+++ b/pkgs/applications/editors/vscode/with-extensions.nix
@@ -52,6 +52,11 @@
 
 let
   inherit (vscode) executableName longName;
+  # The wrapped editor may override `iconName` (e.g. code-cursor, windsurf,
+  # kiro and antigravity-ide all set it to a name without the `vs` prefix). Read
+  # the real value from the package, falling back to the generic.nix default for
+  # editors built before `iconName` was exposed via passthru.
+  iconName = vscode.iconName or "vs${executableName}";
   wrappedPkgVersion = lib.getVersion vscode;
   wrappedPkgName = lib.removeSuffix "-${wrappedPkgVersion}" vscode.name;
 
@@ -100,7 +105,12 @@ runCommand "${wrappedPkgName}-with-extensions-${wrappedPkgVersion}"
         mkdir -p "$out/share/applications"
         mkdir -p "$out/share/pixmaps"
 
-        ln -sT "${vscode}/share/pixmaps/vs${executableName}.png" "$out/share/pixmaps/vs${executableName}.png"
+        ln -sT "${vscode}/share/pixmaps/${iconName}.png" "$out/share/pixmaps/${iconName}.png"
+        # Carry over the themed icons too; the .desktop entry's `Icon=` is
+        # resolved against the icon theme before falling back to pixmaps.
+        if [ -d "${vscode}/share/icons" ]; then
+          ln -sT "${vscode}/share/icons" "$out/share/icons"
+        fi
         ln -sT "${vscode}/share/applications/${executableName}.desktop" "$out/share/applications/${executableName}.desktop"
         ln -sT "${vscode}/share/applications/${executableName}-url-handler.desktop" "$out/share/applications/${executableName}-url-handler.desktop"
         makeWrapper "${vscode}/bin/${executableName}" "$out/bin/${executableName}" ${extensionsFlag}
