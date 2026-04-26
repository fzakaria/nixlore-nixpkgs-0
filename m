From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] vimPlugins.tup: add missing meta attributes
Date: Sun, 26 Apr 2026 23:11:37 +0000
Message-ID: <513814.patch.d6c40e14e7e7@nixpkgs.nixlore.dev>
In-Reply-To: <513814@nixpkgs.nixlore.dev>
References: <513814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513814/commits/d6c40e14e7e730c825ddcba9edfda9d99d3dfce7
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/tup/default.nix       | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/tup/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/tup/default.nix
index 6a92e835a642..0a2524efe301 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/tup/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/tup/default.nix
@@ -17,5 +17,16 @@ vimUtils.buildVimPlugin {
     cp "${ftdetect}" vim-plugin/ftdetect/tup.vim
     cd vim-plugin
   '';
-  meta.maintainers = with lib.maintainers; [ enderger ];
+  meta = {
+    inherit (tup.meta)
+      description
+      mainProgram
+      longDescription
+      homepage
+      license
+      platforms
+      broken
+      ;
+    maintainers = with lib.maintainers; [ enderger ];
+  };
 }
