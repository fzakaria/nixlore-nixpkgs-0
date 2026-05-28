From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutter: fix cross compilation splicing
Date: Thu, 28 May 2026 17:16:49 +0000
Message-ID: <525259.patch.6f10040be455@nixpkgs.nixlore.dev>
In-Reply-To: <525259@nixpkgs.nixlore.dev>
References: <525259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525259/commits/6f10040be4551217a7d7e17d25f20cd7932f3c3d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #510432.

Co-Authored-By: Yves Fischer <yvesf+git@xapek.org>
---
 pkgs/by-name/mu/mutter/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index f56610f03041..d6e132537610 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -56,6 +56,7 @@
   gnome-settings-daemon,
   xorg-server,
   python3,
+  python3Packages,
   wayland-scanner,
   wrapGAppsHook4,
   gi-docgen,
@@ -117,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     xvfb-run
     pkg-config
     python3
-    python3.pkgs.argcomplete # for register-python-argcomplete
+    python3Packages.argcomplete # for register-python-argcomplete
     wayland-scanner
     wrapGAppsHook4
     gi-docgen
