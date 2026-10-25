From: "Ludovic Vanasse" <mail@ludovicvanasse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tracecompass: expose GSettings schemas to launcher
Date: Sun, 25 Oct 2026 17:07:37 +0000
Message-ID: <578901.patch.93c2105d44bc@nixpkgs.nixlore.dev>
In-Reply-To: <578901@nixpkgs.nixlore.dev>
References: <578901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578901/commits/93c2105d44bcdf7f977afc727eb808e779c45d59
X-GitHub-Login: lvanasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Trace Import file chooser can abort when GTK cannot find any GSettings schemas. Point the launcher at the desktop and GTK schema directories, then check that its generated environment resolves both schemas in the smoke test.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/tr/tracecompass/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tracecompass/package.nix b/pkgs/by-name/tr/tracecompass/package.nix
index 199a5925c708..02fdd6ff7b7c 100644
--- a/pkgs/by-name/tr/tracecompass/package.nix
+++ b/pkgs/by-name/tr/tracecompass/package.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: rec {
           zlib
         ]
       } \
-      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
+      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}" \
       --set-default GDK_BACKEND x11 \
       --run 'if [[ " $* " != *" -configuration "* ]]; then
          set -- -configuration "$HOME/.tracecompass/${version}/configuration" "$@"
@@ -129,6 +129,14 @@ stdenv.mkDerivation (finalAttrs: rec {
         export XDG_CACHE_HOME="$HOME/.cache"
         export XDG_CONFIG_HOME="$HOME/.config"
 
+        # Exercise the launcher's environment through the GSettings lookup
+        # used by GTK's file chooser during trace import.
+        sed '$c exec ${glib.bin}/bin/gsettings list-schemas' \
+          ${lib.getExe finalAttrs.finalPackage} > "$HOME/schema-check"
+        chmod +x "$HOME/schema-check"
+        "$HOME/schema-check" | grep -qx org.gtk.Settings.FileChooser
+        "$HOME/schema-check" | grep -qx org.gnome.desktop.interface
+
         workspace="$HOME/workspace"
         mkdir -p "$workspace"
         logFile="$workspace/.metadata/.log"
