From: "Axel Forsman" <axel@axelf.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.extra-cmake-modules: fix SYSTEMDUSERUNITDIR
Date: Fri, 01 Aug 2025 10:19:57 +0000
Message-ID: <430078.patch.c77ab6cdbb17@nixpkgs.nixlore.dev>
In-Reply-To: <430078@nixpkgs.nixlore.dev>
References: <430078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430078/commits/c77ab6cdbb1719671611a96fbdc8aee3164be13a
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd wants user service units in lib/systemd/user in which case
move-systemd-user-units.sh will mirror them to share/systemd/user.
---
 pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh b/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
index 51152abbc3a9..92c188b0f127 100644
--- a/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
+++ b/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
@@ -65,7 +65,7 @@ ecmPostHook() {
     appendToVar cmakeFlags "-DKDE_INSTALL_AUTOSTARTDIR=${!outputBin}/etc/xdg/autostart"
     appendToVar cmakeFlags "-DKDE_INSTALL_LOGGINGCATEGORIESDIR=${!outputLib}/share/qlogging-categories6"
     appendToVar cmakeFlags "-DKDE_INSTALL_SYSTEMDUNITDIR=${!outputBin}/lib/systemd"
-    appendToVar cmakeFlags "-DKDE_INSTALL_SYSTEMDUSERUNITDIR=${!outputBin}/share/systemd/user"
+    appendToVar cmakeFlags "-DKDE_INSTALL_SYSTEMDUSERUNITDIR=${!outputBin}/lib/systemd/user"
 }
 postHooks+=(ecmPostHook)
 
