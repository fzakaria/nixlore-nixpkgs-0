From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins.mirth: init at mirth.version
Date: Sun, 14 Jun 2026 18:36:16 +0000
Message-ID: <531744.patch.0ab8999464e6@nixpkgs.nixlore.dev>
In-Reply-To: <531744@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744/commits/0ab8999464e63ba44b322027d18ba96d7e9601d4
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/mirth/default.nix   | 15 +++++++++++++++
 pkgs/by-name/mi/mirth/package.nix                 |  4 ++--
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix
new file mode 100644
index 000000000000..3409d9f27312
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix
@@ -0,0 +1,15 @@
+{ vimUtils, mirth }:
+
+vimUtils.buildVimPlugin {
+  pname = "mirth";
+  inherit (mirth) version;
+  src = mirth.vim;
+  meta = {
+    inherit (mirth.meta)
+      homepage
+      license
+      platforms
+      ;
+    description = "Syntax highlighting & filetype detection for the Mirth programming language";
+  };
+}
diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
index 23036eac3194..a50de7b73adb 100644
--- a/pkgs/by-name/mi/mirth/package.nix
+++ b/pkgs/by-name/mi/mirth/package.nix
@@ -66,12 +66,12 @@ stdenv.mkDerivation {
     runHook preInstall
 
     install -d "$lib/lib/mirth" "$doc/share/doc/mirth/tutorial" \
-      "$examples/share/mirth/examples" "$vim/share/vim-plugins/mirth"
+      "$examples/share/mirth/examples" "$vim"
 
     cp -Tr lib "$lib/lib/mirth"
     cp -Tr examples "$examples/share/mirth/examples"
     cp -Tr tutorial "$doc/share/doc/mirth/tutorial"
-    cp -Tr tools/mirth-vim  "$vim/share/vim-plugins/mirth"
+    cp -Tr tools/mirth-vim  "$vim"
 
     bin/mirth2 src/main.mth --docs "$doc/share/doc/mirth" -c
     install -Dm644 LICENSE README.md -t "$doc/share/doc/mirth"
