From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacious-bare: add passthru.updateScript
Date: Mon, 02 Nov 2026 19:09:50 +0000
Message-ID: <582359.patch.8e6d8354cac4@nixpkgs.nixlore.dev>
In-Reply-To: <582359@nixpkgs.nixlore.dev>
References: <582359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582359/commits/8e6d8354cac458a060461d53474b516c87b4b681
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates both audacious-bare and audacious-plugins together, since
they depend on each other.
---
 pkgs/by-name/au/audacious-bare/package.nix    | 12 ++++++++++++
 pkgs/by-name/au/audacious-plugins/package.nix |  2 ++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/by-name/au/audacious-bare/package.nix b/pkgs/by-name/au/audacious-bare/package.nix
index d719e2b7cb79..b37430eed1bd 100644
--- a/pkgs/by-name/au/audacious-bare/package.nix
+++ b/pkgs/by-name/au/audacious-bare/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
   stdenv,
+  _experimental-update-script-combinators,
   audacious-plugins,
   fetchFromGitHub,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   qt6,
   withPlugins ? false,
@@ -44,6 +46,16 @@ stdenv.mkDerivation rec {
     lndir -silent ${audacious-plugins}/share $out/share
   '';
 
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script {
+      attrPath = "audacious-plugins";
+      extraArgs = [ "--version-regex=audacious-plugins-(.*)" ];
+    })
+    (nix-update-script {
+      extraArgs = [ "--version-regex=audacious-(.*)" ];
+    })
+  ];
+
   meta = {
     description = "Lightweight and versatile audio player";
     homepage = "https://audacious-media-player.org";
diff --git a/pkgs/by-name/au/audacious-plugins/package.nix b/pkgs/by-name/au/audacious-plugins/package.nix
index 9921fecc28ce..3c1001f9388e 100644
--- a/pkgs/by-name/au/audacious-plugins/package.nix
+++ b/pkgs/by-name/au/audacious-plugins/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation rec {
   pname = "audacious-plugins";
   version = "4.6.1";
 
+  # Updated together with audacious-bare through audacious-bare's updateScript.
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "audacious-media-player";
     repo = "audacious-plugins";
