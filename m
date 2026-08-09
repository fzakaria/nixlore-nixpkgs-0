From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] spice-glib: darwin: remove obsolete patch and add new patch to fix DRM header inclusion
Date: Sun, 09 Aug 2026 15:12:30 +0000
Message-ID: <550821.patch.a3932d01b65e@nixpkgs.nixlore.dev>
In-Reply-To: <550821@nixpkgs.nixlore.dev>
References: <550821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821/commits/a3932d01b65e7137bc43b43a8f4f10e5812e2606
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spice-glib/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spice-glib/package.nix b/pkgs/by-name/sp/spice-glib/package.nix
index d8898558717f..2824d3ff4e2a 100644
--- a/pkgs/by-name/sp/spice-glib/package.nix
+++ b/pkgs/by-name/sp/spice-glib/package.nix
@@ -188,10 +188,10 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs subprojects/keycodemapdb/tools/keymap-gen
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # don't use version script and don't export symbols
-    substituteInPlace src/meson.build \
-      --replace-fail "spice_gtk_version_script = [" "# spice_gtk_version_script = [" \
-      --replace-fail ",--version-script=@0@'.format(spice_client_glib_syms_path)" "'"
+    # drm/drm_fourcc.h is a Linux kernel uAPI header; only one constant is used
+    substituteInPlace src/channel-display.c --replace-fail \
+      '#include <drm/drm_fourcc.h>' \
+      '#define DRM_FORMAT_MOD_INVALID 0x00ffffffffffffffULL'
   '';
 
   meta = {
