From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins: set meta.generated
Date: Sun, 26 Apr 2026 22:56:39 +0000
Message-ID: <513810.patch.6bcc7eb870e6@nixpkgs.nixlore.dev>
In-Reply-To: <513810@nixpkgs.nixlore.dev>
References: <513810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513810/commits/6bcc7eb870e62395ede1191938e7da993093b5a6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/utils/update.py | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/update.py b/pkgs/applications/editors/vim/plugins/utils/update.py
index 5dd551b4f0cf..4c35d7dd7e56 100755
--- a/pkgs/applications/editors/vim/plugins/utils/update.py
+++ b/pkgs/applications/editors/vim/plugins/utils/update.py
@@ -111,8 +111,11 @@ class VimEditor(nixpkgs_plugin_update.Editor):
     pname = "{plugin.name}";
     version = "{plugin.version}";
     src = {src_nix};
-    meta.homepage = "{repo.uri}";
-    meta.hydraPlatforms = [ ];
+    meta = {
+      homepage = "{repo.uri}";
+      hydraPlatforms = [ ];
+      generated = true;
+     };
   }};
 
 """.format(
