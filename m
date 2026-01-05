From: "Ameya Shenoy" <shenoy.ameya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] gnomeExtensions.forge: 49.2 -> 49.3
Date: Mon, 05 Jan 2026 20:59:50 +0000
Message-ID: <477278.patch.f614b6e8ef4d@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/f614b6e8ef4dde65238f18ab2104989400a7364a
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a bug in the current gnome forge extension which does't toggle
floating windows correctly. There is already a fix present in the forge
repo [here](https://github.com/forge-ext/forge/commit/a2fabeb5102d3b96661cde0e332c288bea21a1a5)

Updating the gnome forge version to incorporate the fix

Signed-off-by: Ameya Shenoy <shenoy.ameya@gmail.com>
(cherry picked from commit 321615de65659e5fff9394ff798b128766afb18b)
---
 pkgs/desktops/gnome/extensions/forge/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/forge/default.nix b/pkgs/desktops/gnome/extensions/forge/default.nix
index f51bfd14205c..eeb41376e369 100644
--- a/pkgs/desktops/gnome/extensions/forge/default.nix
+++ b/pkgs/desktops/gnome/extensions/forge/default.nix
@@ -10,13 +10,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "gnome-shell-extension-forge";
-  version = "49.2-development";
+  version = "49.3-development";
 
   src = fetchFromGitHub {
     owner = "forge-ext";
     repo = "forge";
-    rev = "701e7587e88fd51cc10e0f2fc5124ac61c82cf1c";
-    hash = "sha256-yKBH4Hv4b0CUVubsfs8a8fg3nIuogvGp5DJT/HjBcns=";
+    rev = "a2fabeb5102d3b96661cde0e332c288bea21a1a5";
+    hash = "sha256-nk2olkhNX7dIKO9xYR1yWaaKHjxtMv7mPvmUf2sCDD8=";
   };
 
   nativeBuildInputs = [ glib ];
