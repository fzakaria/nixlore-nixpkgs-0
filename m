From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty: add `xdg_portal` output
Date: Wed, 18 Nov 2026 10:53:15 +0000
Message-ID: <589880.patch.281ab2cb5b1c@nixpkgs.nixlore.dev>
In-Reply-To: <589880@nixpkgs.nixlore.dev>
References: <589880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589880/commits/281ab2cb5b1c7eaea30620c5df18cab3e53dad71
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitty/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index d76e5c08b921..25ad3510dd79 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -133,6 +133,7 @@ buildPythonApplication rec {
     "terminfo"
     "shell_integration"
     "kitten"
+    "xdg_portal"
   ];
 
   patches = [
@@ -330,6 +331,13 @@ buildPythonApplication rec {
 
     cp -r 'shell-integration' "$shell_integration"
 
+    mkdir -p "$xdg_portal/share"
+    export XDG_DATA_DIRS="$xdg_portal/share"
+    export XDG_DATA_HOME="$xdg_portal/share"
+    export XDG_CONFIG_HOME="$xdg_portal/share"
+    export XDG_CURRENT_DESKTOP=common
+    "$kitten/bin/kitten" desktop-ui enable-portal
+
     runHook postInstall
   '';
 
