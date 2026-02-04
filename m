From: "Mag1cByt3s" <ppeinecke@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] equibop: fix EROFS settings.json writes
Date: Wed, 04 Feb 2026 04:45:59 +0000
Message-ID: <486823.patch.2f154327acc5@nixpkgs.nixlore.dev>
In-Reply-To: <486823@nixpkgs.nixlore.dev>
References: <486823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486823/commits/2f154327acc5a038b627531342b0012abab4ade3
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Equibop mutates ~/.config/equibop/settings/settings.json at runtime.
When that file is managed by tools like Home Manager it may be a symlink
into the Nix store, making it read-only and causing EROFS errors.

Wrap the launcher to replace a read-only store symlink with a writable
copy before starting the app.

Also ensure speech-dispatcher is available in PATH when TTS support is
enabled and gate the flag behind NIXOS_SPEECH, matching vesktop.
---
 pkgs/by-name/eq/equibop/package.nix | 31 ++++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
index 51163aad809b..1bfab3746d79 100644
--- a/pkgs/by-name/eq/equibop/package.nix
+++ b/pkgs/by-name/eq/equibop/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
+  coreutils,
   electron,
   python3Packages,
   pipewire,
@@ -13,6 +14,7 @@
   autoPatchelfHook,
   bun,
   nodejs,
+  speechd,
   withTTS ? true,
   withMiddleClickScroll ? false,
 }:
@@ -118,8 +120,35 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     makeWrapper ${electron}/bin/electron $out/bin/equibop \
+      --prefix PATH : ${lib.makeBinPath ([ coreutils ] ++ lib.optionals withTTS [ speechd ])} \
+      --run '
+        cfg_home="''${XDG_CONFIG_HOME:-$HOME/.config}"
+        cfg_file="$cfg_home/equibop/settings/settings.json"
+
+        # Home Manager (and similar tooling) may symlink config files into the
+        # Nix store, which is read-only. Equibop expects to mutate this file at
+        # runtime, so replace a read-only symlink with a writable copy.
+        if [[ -L "$cfg_file" && ! -w "$cfg_file" ]]; then
+          target="$(readlink -f "$cfg_file" 2>/dev/null || true)"
+          if [[ "$target" == /nix/store/* ]]; then
+            cfg_dir="''${cfg_file%/*}"
+            mkdir -p "$cfg_dir"
+            tmp="$(mktemp -p "$cfg_dir" settings.json.XXXXXX)"
+            if cp -L "$cfg_file" "$tmp" 2>/dev/null; then
+              rm -f "$cfg_file"
+              mv -f "$tmp" "$cfg_file"
+            else
+              rm -f "$tmp"
+              rm -f "$cfg_file"
+            fi
+          fi
+        fi
+      ' \
       --add-flags $out/opt/Equibop/resources/app.asar \
-      ${lib.optionalString withTTS "--add-flags \"--enable-speech-dispatcher\""} \
+      ${lib.strings.optionalString withTTS ''
+        --run 'if [[ "''${NIXOS_SPEECH:-default}" != "False" ]]; then NIXOS_SPEECH=True; else unset NIXOS_SPEECH; fi' \
+        --add-flags "\''${NIXOS_SPEECH:+--enable-speech-dispatcher}" \
+      ''} \
       ${lib.optionalString withMiddleClickScroll "--add-flags \"--enable-blink-features=MiddleClickAutoscroll\""} \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
   '';
