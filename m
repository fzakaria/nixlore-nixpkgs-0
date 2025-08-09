From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] deepin-icon-theme: set dontWrapQtApps
Date: Sat, 09 Aug 2025 06:53:42 +0000
Message-ID: <432198.patch.5bbf19b093c0@nixpkgs.nixlore.dev>
In-Reply-To: <432198@nixpkgs.nixlore.dev>
References: <432198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432198/commits/5bbf19b093c086615c60cd6220ebf0d088fa8c19
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/artwork/deepin-icon-theme/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/deepin/artwork/deepin-icon-theme/default.nix b/pkgs/desktops/deepin/artwork/deepin-icon-theme/default.nix
index 7f19e8fd010d..34e6cb0a7079 100644
--- a/pkgs/desktops/deepin/artwork/deepin-icon-theme/default.nix
+++ b/pkgs/desktops/deepin/artwork/deepin-icon-theme/default.nix
@@ -27,6 +27,9 @@ stdenvNoCC.mkDerivation rec {
 
   propagatedBuildInputs = [ papirus-icon-theme ];
 
+  # breeze-icons propagates qtbase
+  dontWrapQtApps = true;
+
   dontDropIconThemeCache = true;
 
   # Remove broken symbolic link(https://github.com/linuxdeepin/developer-center/issues/11245)
