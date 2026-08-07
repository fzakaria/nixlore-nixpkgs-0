From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] wrapGAppsHook: don't clobber XDG_DATA_DIRS default
Date: Fri, 07 Aug 2026 14:52:10 +0000
Message-ID: <550199.patch.f97de6d7cdb4@nixpkgs.nixlore.dev>
In-Reply-To: <550199@nixpkgs.nixlore.dev>
References: <550199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550199/commits/f97de6d7cdb4765f43e60fdc7cc2e0e4fb0c02b3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper is supposed to transparently add things to XDG_DATA_DIRS,
not to take things out of it.  But because XDG_DATA_DIRS has an
implicit default if unset, and the wrapper set XDG_DATA_DIRS without
preserving that default value if it was unset outside the wrapper,
that's what it was doing in practice.

I've tested that these default paths are not accidentally added if
XDG_DATA_DIRS is set outside the wrapper, and that the other
directories we want to add to XDG_DATA_DIRS are correctly included in
both cases.
---
 .../setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh     | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
index ef2c02dff02e..a9b8b393c8da 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
@@ -14,6 +14,16 @@ gappsWrapperArgsHook() {
         gappsWrapperArgs+=(--set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE")
     fi
 
+    # Per the XDG Base Directories Specification, XDG_DATA_DIRS
+    # defaults to /usr/local/share/:/usr/share/ if unset.  To preserve
+    # the transparency of the wrapper, continue including these paths
+    # if XDG_DATA_DIRS is not set outside the wrapper.  This is
+    # important for programs to work properly on non-NixOS systems
+    # where these paths exist.
+    if [ -n "$GSETTINGS_SCHEMAS_PATH" ] || [ -d "${prefix:?}/share" ]; then
+        gappsWrapperArgs+=(--set-default XDG_DATA_DIRS /usr/local/share/:/usr/share/)
+    fi
+
     if [ -n "$GSETTINGS_SCHEMAS_PATH" ]; then
         gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH")
     fi
