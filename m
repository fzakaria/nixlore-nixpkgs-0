From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome2.gtksourceview: resolve missing AM_GNU_GETTEXT_VERSION build failure
Date: Sun, 24 May 2026 15:30:34 +0000
Message-ID: <523652.patch.75e99893ae92@nixpkgs.nixlore.dev>
In-Reply-To: <523652@nixpkgs.nixlore.dev>
References: <523652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523652/commits/75e99893ae92d05cf5af7bb769a0676a9ead87f3
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix b/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix
index f7035701133f..7178c91b5837 100644
--- a/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix
+++ b/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix
@@ -73,6 +73,11 @@ stdenv.mkDerivation (finalAttrs: {
     gtk-mac-integration-gtk2
   ];
 
+  # where to find the AM_GNU_GETTEXT_VERSION macro
+  preHook = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    addToSearchPath ACLOCAL_PATH ${gettext}/share/gettext/m4
+  '';
+
   doCheck = false; # requires X11 daemon
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
