From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-wayland-hotkeys: 1.1.0 -> 1.1.1
Date: Sat, 18 Jul 2026 19:03:02 +0000
Message-ID: <543297.patch.fa8127e51afd@nixpkgs.nixlore.dev>
In-Reply-To: <543297@nixpkgs.nixlore.dev>
References: <543297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543297/commits/fa8127e51afd2f94032e41ae00a5530142298c66
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/obs-wayland-hotkeys/default.nix    | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix
index d28807edc33f..c42e363cc7e9 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix
@@ -6,17 +6,17 @@
   obs-studio,
   pkg-config,
   qtbase,
+  nix-update-script,
 }:
-
 stdenv.mkDerivation (finalAttr: {
   pname = "obs-wayland-hotkeys";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "leia-uwu";
     repo = "obs-wayland-hotkeys";
     tag = "v${finalAttr.version}";
-    hash = "sha256-vOQfOEAnxn5vCaWpwDED1C107BB/d7T10kmKTXJ4k8k=";
+    hash = "sha256-m/AW2glyxJLPWcptZYbZ9Befm4gNmD1V3JDC8hjKtkA=";
   };
 
   nativeBuildInputs = [
@@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttr: {
 
   dontWrapQtApps = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "OBS Studio plugin to integrate OBS hotkeys with the Wayland global shortcuts portal";
     homepage = "https://github.com/leia-uwu/obs-wayland-hotkeys";
