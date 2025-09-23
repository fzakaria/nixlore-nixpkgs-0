From: "Susan" <susan@susan.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todoist-electron: respect NIXOS_OZONE_WL
Date: Tue, 23 Sep 2025 10:56:43 +0000
Message-ID: <445508.patch.05b04db5e49d@nixpkgs.nixlore.dev>
In-Reply-To: <445508@nixpkgs.nixlore.dev>
References: <445508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445508/commits/05b04db5e49dfe8bd99531c02f898211d179988a
X-GitHub-Login: susanthenerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todoist-electron/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/to/todoist-electron/package.nix b/pkgs/by-name/to/todoist-electron/package.nix
index 69a4cbd07fbf..c0e39da0f103 100644
--- a/pkgs/by-name/to/todoist-electron/package.nix
+++ b/pkgs/by-name/to/todoist-electron/package.nix
@@ -3,6 +3,7 @@
   appimageTools,
   fetchurl,
   asar,
+  makeWrapper,
 }:
 
 let
@@ -38,6 +39,10 @@ appimageTools.wrapAppImage {
     substituteInPlace $out/share/applications/todoist.desktop \
       --replace-fail "Exec=AppRun" "Exec=todoist-electron --" \
       --replace-fail "Exec=todoist" "Exec=todoist-electron --"
+
+    . ${makeWrapper}/nix-support/setup-hook
+    wrapProgram $out/bin/todoist-electron \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
   '';
 
   meta = {
