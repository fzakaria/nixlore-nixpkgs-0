From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] lomiri.lomiri-content-hub: Fix compat with newer gsettings-qt
Date: Thu, 04 Dec 2025 09:40:39 +0000
Message-ID: <467786.patch.7df5125ae2f7@nixpkgs.nixlore.dev>
In-Reply-To: <467786@nixpkgs.nixlore.dev>
References: <467786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467786/commits/7df5125ae2f7f557ed4752868ecea1d7a59e19f2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix b/pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix
index 9597f4176cc8..472c4de0d005 100644
--- a/pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix
@@ -59,6 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
     # Don't override default theme search path (which honours XDG_DATA_DIRS) with a FHS assumption
     substituteInPlace import/Lomiri/Content/contenthubplugin.cpp \
       --replace-fail 'QIcon::setThemeSearchPaths(QStringList() << ("/usr/share/icons/"));' ""
+
+    # https://gitlab.com/ubports/development/core/lomiri-content-hub/-/merge_requests/54
+    substituteInPlace src/com/lomiri/content/service/registry.h \
+      --replace-fail '<QGSettings/QGSettings>' '<QGSettings>'
   '';
 
   strictDeps = true;
