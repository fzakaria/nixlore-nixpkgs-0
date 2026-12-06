From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pantheon.wingpanel: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:00:38 +0000
Message-ID: <598333.patch.3f8ade74ade4@nixpkgs.nixlore.dev>
In-Reply-To: <598333@nixpkgs.nixlore.dev>
References: <598333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598333/commits/3f8ade74ade47e9ed39d289ffe56d914267b7a3f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/pantheon/desktop/wingpanel/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/pantheon/desktop/wingpanel/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
index 2ceb5e30c23b..976fdd1b3861 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
@@ -15,6 +15,7 @@
   libgee,
   granite,
   gettext,
+  hicolor-icon-theme,
   mutter,
   wayland,
   json-glib,
@@ -41,8 +42,12 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gettext
+    hicolor-icon-theme # Populates XDG_ICON_DIRS from buildInputs
     meson
     ninja
     pkg-config
