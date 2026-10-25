From: "Ludovic Vanasse" <mail@ludovicvanasse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tracecompass: clarify GSettings smoke test
Date: Sun, 25 Oct 2026 17:07:39 +0000
Message-ID: <578901.patch.e26baef39d6e@nixpkgs.nixlore.dev>
In-Reply-To: <578901@nixpkgs.nixlore.dev>
References: <578901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578901/commits/e26baef39d6e182f9a6fc5534588fe25bc7f61a0
X-GitHub-Login: lvanasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run the schema lookup once through the generated launcher environment,
then check that both required schemas are available.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/tr/tracecompass/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tracecompass/package.nix b/pkgs/by-name/tr/tracecompass/package.nix
index 4e879f630db0..e2003f29896a 100644
--- a/pkgs/by-name/tr/tracecompass/package.nix
+++ b/pkgs/by-name/tr/tracecompass/package.nix
@@ -138,13 +138,14 @@ stdenv.mkDerivation (finalAttrs: rec {
         export XDG_CACHE_HOME="$HOME/.cache"
         export XDG_CONFIG_HOME="$HOME/.config"
 
-        # Exercise the launcher's environment through the GSettings lookup
-        # used by GTK's file chooser during trace import.
+        # Replace only the launcher's final exec, keeping its environment setup.
+        # GTK's file chooser needs both schemas when importing a trace.
         sed '$c exec ${glib.bin}/bin/gsettings list-schemas' \
           ${lib.getExe finalAttrs.finalPackage} > "$HOME/schema-check"
         chmod +x "$HOME/schema-check"
-        "$HOME/schema-check" | grep -qx org.gtk.Settings.FileChooser
-        "$HOME/schema-check" | grep -qx org.gnome.desktop.interface
+        "$HOME/schema-check" > "$HOME/schemas"
+        grep -qx org.gtk.Settings.FileChooser "$HOME/schemas"
+        grep -qx org.gnome.desktop.interface "$HOME/schemas"
 
         workspace="$HOME/workspace"
         mkdir -p "$workspace"
