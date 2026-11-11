From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] gnome-keyring: fix checkPhase hook order, use --replace-fail
Date: Wed, 11 Nov 2026 13:00:25 +0000
Message-ID: <586703.patch.b27bac54b656@nixpkgs.nixlore.dev>
In-Reply-To: <586703@nixpkgs.nixlore.dev>
References: <586703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586703/commits/b27bac54b65669713b36abfc5b2ed92e9dd15329
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checkPhase runs postCheck before the tests and preCheck after them.
Swap the two hooks. Replace the deprecated --replace with
--replace-fail; every substituted file contains the path.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gn/gnome-keyring/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
index 8314a756572d..22bf192de919 100644
--- a/pkgs/by-name/gn/gnome-keyring/package.nix
+++ b/pkgs/by-name/gn/gnome-keyring/package.nix
@@ -80,14 +80,14 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   checkPhase = ''
-    runHook postCheck
+    runHook preCheck
 
     export HOME=$(mktemp -d)
     dbus-run-session \
       --config-file=${dbus}/share/dbus-1/session.conf \
       meson test --print-errorlogs
 
-    runHook preCheck
+    runHook postCheck
   '';
 
   postFixup =
@@ -104,9 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString useWrappedDaemon ''
       files=($out/etc/xdg/autostart/* $out/share/dbus-1/services/*)
 
-      for file in ''${files[*]}; do
-        substituteInPlace $file \
-          --replace "$out/bin/gnome-keyring-daemon" "/run/wrappers/bin/gnome-keyring-daemon"
+      for file in "''${files[@]}"; do
+        substituteInPlace "$file" \
+          --replace-fail "$out/bin/gnome-keyring-daemon" "/run/wrappers/bin/gnome-keyring-daemon"
       done
     '';
 
