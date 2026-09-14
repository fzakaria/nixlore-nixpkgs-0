From: "Celio Grand" <celiogrand@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] todesk: 4.9.6.0 -> 4.9.8.1
Date: Mon, 14 Sep 2026 06:40:08 +0000
Message-ID: <563106.patch.077da78d3edc@nixpkgs.nixlore.dev>
In-Reply-To: <563106@nixpkgs.nixlore.dev>
References: <563106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563106/commits/077da78d3edc9bf0697f79d2c11c02c0139495f5
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.todesk.com/linux.html

Add D-Bus and PipeWire for the new direct ELF dependencies. Fetch from
upstream with a browser user agent to avoid the CDN's JavaScript challenge.

Restore procps: incoming sessions run ps to discover Xorg's -auth file.
Without it, the daemon logs missing ps and X authorization errors, then
falls back to a fake capturer. GUI startup and outgoing sessions did not
exercise this path.

Built on x86_64-linux. Checked 25 regular ELF files in the FHS environment
with no unresolved dependencies. Verified Xauthority discovery and root
window capture under the service's sandbox settings; the user confirmed
outgoing and incoming video/mouse control on Xorg/Xfce after restoring ps.

Assisted-by: omp (openai-codex/gpt-6-astra)
---
 pkgs/by-name/to/todesk/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 8be26ff3281d..725d00ad2613 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  procps,
   fetchurl,
   dpkg,
   writeShellScript,
@@ -9,6 +10,8 @@
   kmod,
   systemdMinimal,
   glib,
+  dbus,
+  pipewire,
   pulseaudio,
   libxext,
   libx11,
@@ -38,13 +41,18 @@
 }:
 
 let
-  version = "4.9.6.0";
+  version = "4.9.8.1";
   todesk-unwrapped = stdenv.mkDerivation (finalAttrs: {
     pname = "todesk-unwrapped";
     version = version;
     src = fetchurl {
-      url = "https://web.archive.org/web/20260908130616if_/https://dl.todesk.com/linux/todesk-v4.9.6.0-amd64.deb";
-      hash = "sha256-t+KgiUmW7k40/LPd+zlpLHKUPAWxM6c69J9IBD19rBY=";
+      url = "https://dl.todesk.com/linux/todesk-v${version}-amd64.deb";
+      hash = "sha256-oleRbDLKeSgm3RAnWWOVJ4JZBQ/uQsqP0KCqqIUZQOE=";
+      # The upstream CDN returns a JavaScript challenge for curl's default user agent.
+      curlOptsList = [
+        "--user-agent"
+        "Mozilla"
+      ];
     };
     nativeBuildInputs = [ dpkg ];
 
@@ -79,12 +87,16 @@ buildFHSEnv {
   pname = "todesk";
   targetPkgs = pkgs: [
     todesk-unwrapped
+    # Incoming sessions use ps to discover Xorg's -auth file.
+    procps
     pulseaudio
     nspr
     kmod
     libxi
     systemdMinimal
     glib
+    dbus
+    pipewire
     libz
     libx11
     libxext
