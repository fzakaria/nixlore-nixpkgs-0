From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPluginsUpdater: inherit license variables into global scope
Date: Sun, 03 May 2026 20:19:52 +0000
Message-ID: <516215.patch.0737305c9b1e@nixpkgs.nixlore.dev>
In-Reply-To: <516215@nixpkgs.nixlore.dev>
References: <516215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516215/commits/0737305c9b1eeeb3e9c41447fd4b5c42cc767217
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/utils/update.py | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/update.py b/pkgs/applications/editors/vim/plugins/utils/update.py
index 7286b8195e29..741b90f19b10 100755
--- a/pkgs/applications/editors/vim/plugins/utils/update.py
+++ b/pkgs/applications/editors/vim/plugins/utils/update.py
@@ -95,7 +95,10 @@ class VimEditor(nixpkgs_plugin_update.Editor):
                   fetchFromGitHub,
                   fetchgit,
                 }:
-
+                let
+                  inherit (lib.licenses) unfree;
+                  inherit (lib.meta) getLicenseFromSpdxId;
+                in
                 final: prev: {
                 """
                 )
@@ -128,9 +131,9 @@ class VimEditor(nixpkgs_plugin_update.Editor):
                 license_spdx_id, license_spdx_id
             )
         license_nix = (
-            f"    meta.license = lib.meta.getLicenseFromSpdxId {json.dumps(license_spdx_id)};\n"
+            f"    meta.license = getLicenseFromSpdxId {json.dumps(license_spdx_id)};\n"
             if license_spdx_id
-            else "    meta.license = lib.licenses.unfree;\n"
+            else "    meta.license = unfree;\n"
         )
         content += """{buildFn} {{
     pname = "{plugin.name}";
