From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.deoplete-go: mark as broken on darwin
Date: Tue, 09 Dec 2025 11:31:59 +0000
Message-ID: <469262.patch.a9f02a8ccdd3@nixpkgs.nixlore.dev>
In-Reply-To: <469262@nixpkgs.nixlore.dev>
References: <469262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469262/commits/a9f02a8ccdd309b7100c2334762a28e0d36e35dd
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 2a7748b830ae..07f5c8feb93a 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1066,7 +1066,7 @@ assertNoAdditions {
     ];
   };
 
-  deoplete-go = super.deoplete-go.overrideAttrs {
+  deoplete-go = super.deoplete-go.overrideAttrs (old: {
     nativeBuildInputs = [ (python3.withPackages (ps: with ps; [ setuptools ])) ];
     buildPhase = ''
       pushd ./rplugin/python3/deoplete/ujson
@@ -1074,7 +1074,14 @@ assertNoAdditions {
       popd
       find ./rplugin/ -name "ujson*.so" -exec mv -v {} ./rplugin/python3/ \;
     '';
-  };
+
+    meta = old.meta // {
+      # we did not touch this plugin in years, no idea why it suddenly broke
+      # and only on darwin
+      # ModuleNotFoundError: No module named 'setuptools'
+      broken = stdenv.hostPlatform.isDarwin;
+    };
+  });
 
   deoplete-khard = super.deoplete-khard.overrideAttrs (old: {
     dependencies = [ self.deoplete-nvim ];
