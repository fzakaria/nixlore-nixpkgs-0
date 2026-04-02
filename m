From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate-wayland-session: 1.28.4 -> 1.28.5
Date: Thu, 02 Apr 2026 15:36:50 +0000
Message-ID: <506042.patch.20d68032ff29@nixpkgs.nixlore.dev>
In-Reply-To: <506042@nixpkgs.nixlore.dev>
References: <506042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506042/commits/20d68032ff2972da81fdbd718724c26c39e6b356
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/mate-wayland-session/compare/v1.28.4...v1.28.5
---
 pkgs/by-name/ma/mate-wayland-session/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/mate-wayland-session/package.nix b/pkgs/by-name/ma/mate-wayland-session/package.nix
index d9f9ca89ef30..5ddeb27b4f66 100644
--- a/pkgs/by-name/ma/mate-wayland-session/package.nix
+++ b/pkgs/by-name/ma/mate-wayland-session/package.nix
@@ -14,13 +14,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mate-wayland-session";
-  version = "1.28.4";
+  version = "1.28.5";
 
   src = fetchFromGitHub {
     owner = "mate-desktop";
     repo = "mate-wayland-session";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jcYkiJOo1k0bMP/LkBW+QIrSyoj6qi8zZMTxqmuNQd0=";
+    hash = "sha256-YWuBAzsLrvnwGgXbcDzIZtQIscIl37Y3wIRCOKidtYo=";
   };
 
   nativeBuildInputs = [
@@ -33,9 +33,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     substituteInPlace session/mate-wayland-components.sh \
       --replace-fail "polkit-mate-authentication-agent-1" "${mate-polkit}/libexec/polkit-mate-authentication-agent-1" \
       --replace-fail "mate-notification-daemon" "${mate-notification-daemon}/libexec/mate-notification-daemon" \
-      --replace-fail "mate-settings-daemon" "${mate-settings-daemon}/libexec/mate-settings-daemon" \
-      --replace-fail "cat /usr/bin/blueman-applet" "command -v blueman-applet" \
-      --replace-fail "cat /usr/bin/gnome-keyring-daemon" "command -v gnome-keyring-daemon"
+      --replace-fail "mate-settings-daemon" "${mate-settings-daemon}/libexec/mate-settings-daemon"
 
     substituteInPlace session/mate-wayland.sh \
       --replace-fail "/usr/share/doc/wayfire/examples/wayfire.ini" "${wayfire.src}/wayfire.ini"
@@ -43,7 +41,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru = {
     providedSessions = [ "MATE" ];
-    updateScript = gitUpdater { rev-prefix = "v"; };
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+      odd-unstable = true;
+    };
   };
 
   meta = {
