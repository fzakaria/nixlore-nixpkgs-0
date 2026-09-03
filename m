From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] rosec: scan a system provider path in the nix store
Date: Thu, 03 Sep 2026 10:55:04 +0000
Message-ID: <559492.patch.e60397ab78f9@nixpkgs.nixlore.dev>
In-Reply-To: <559492@nixpkgs.nixlore.dev>
References: <559492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559492/commits/e60397ab78f9516a7ff473fbfaa68d3e54daf785
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

discovery.rs hardcodes the system plugin scan directory to
/usr/lib/rosec/providers, which does not exist on NixOS, and offers no
environment variable, feature flag or cfg to override it. Repoint the
constant at $out/lib/rosec/providers with a pre-compile text
substitution so the store path lands in the binary, and symlink any
caller-supplied provider packages into that directory from postInstall
instead of merging them into the top-level symlinkJoin. This bakes the
providers into the daemon's own output, so rosecd discovers them from
the system path without per-user copies under
~/.local/share/rosec/providers.
---
 pkgs/by-name/ro/rosec/package.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rosec/package.nix b/pkgs/by-name/ro/rosec/package.nix
index 745f65b10615..e03e696e594f 100644
--- a/pkgs/by-name/ro/rosec/package.nix
+++ b/pkgs/by-name/ro/rosec/package.nix
@@ -64,6 +64,16 @@ symlinkJoin (
         stdenv.cc.cc.lib
       ];
 
+      postPatch = ''
+        # discovery.rs hardcodes the system provider scan path to
+        # /usr/lib/rosec/providers. Repoint it at this derivation's output so
+        # providers baked into $out are discovered. This is a text
+        # substitution before compilation, so the store-path length is not a
+        # problem.
+        substituteInPlace rosec-wasm/src/discovery.rs \
+          --replace-fail '/usr/lib/rosec/providers' "$out/lib/rosec/providers"
+      '';
+
       preCheck = ''
         export $(dbus-launch --config-file=${dbus}/share/dbus-1/session.conf)
         # rosec-vault sidecar tests require writable xdg data directory
@@ -78,6 +88,15 @@ symlinkJoin (
 
         mv $out/bin/rosec-pam-unlock $out/libexec/rosec/
 
+        # Bake any caller-supplied providers into the system provider dir that
+        # SYSTEM_PLUGIN_DIR (patched in postPatch) now points at, so the daemon
+        # discovers them without any user-dir copies.
+        for p in ${builtins.toString provider}; do
+          for f in "$p"/lib/rosec/providers/*; do
+            ln -s "$f" "$out/lib/rosec/providers/"
+          done
+        done
+
         # `rosec enable` writes the D-Bus, systemd user unit and xdg portal
         # registrations to $XDG_CONFIG_HOME and $XDG_DATA_HOME, which are
         # redirected into the output here.
@@ -92,8 +111,7 @@ symlinkJoin (
     paths = [
       rosecCore
       rosecPam
-    ]
-    ++ provider;
+    ];
 
     __structuredAttrs = true;
     strictDeps = true;
