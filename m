From: "coolGi" <me@coolgi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimageTools: unset QT_PLUGIN_PATH to avoid conflict between QT versions packaged by system & appimage
Date: Mon, 19 Jan 2026 17:31:13 +0000
Message-ID: <481707.patch.240a5329a3c0@nixpkgs.nixlore.dev>
In-Reply-To: <481707@nixpkgs.nixlore.dev>
References: <481707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481707/commits/240a5329a3c01f2798bdced28ae8b5a3f68a05b9
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/appimage-exec.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/appimage/appimage-exec.sh b/pkgs/build-support/appimage/appimage-exec.sh
index 29b695fd0848..74a37055c862 100755
--- a/pkgs/build-support/appimage/appimage-exec.sh
+++ b/pkgs/build-support/appimage/appimage-exec.sh
@@ -74,6 +74,10 @@ apprun() {
   else echo "$(basename "$APPIMAGE")" installed in "$APPDIR"
   fi
 
+  # Fix potential for the appimages to try to import libraries from QT
+  # installed on the system, causing a version mismatch
+  unset QT_PLUGIN_PATH
+
   export PATH="$PATH:$PWD/usr/bin"
 }
 
