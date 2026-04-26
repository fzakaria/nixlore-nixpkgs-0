From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vimPlugins.meson: add missing meta attributes
Date: Sun, 26 Apr 2026 23:11:36 +0000
Message-ID: <513814.patch.bfd7e23a4771@nixpkgs.nixlore.dev>
In-Reply-To: <513814@nixpkgs.nixlore.dev>
References: <513814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513814/commits/bfd7e23a4771d9a9c9b1347b6786b10348ec6c4c
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/meson/default.nix     | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/meson/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/meson/default.nix
index 53efe4a19200..cc81c6815cb9 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/meson/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/meson/default.nix
@@ -6,5 +6,16 @@
 vimUtils.buildVimPlugin {
   inherit (meson) pname version src;
   preInstall = "cd data/syntax-highlighting/vim";
-  meta.maintainers = with lib.maintainers; [ vcunat ];
+
+  meta = {
+    inherit (meson.meta)
+      homepage
+      description
+      mainProgram
+      longDescription
+      license
+      platforms
+      ;
+    maintainers = with lib.maintainers; [ vcunat ];
+  };
 }
