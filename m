From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vimPluginsUpdater: use lib.sources.sourceByGlobs
Date: Sat, 04 Jul 2026 06:49:14 +0000
Message-ID: <538314.patch.576870d97cc2@nixpkgs.nixlore.dev>
In-Reply-To: <538314@nixpkgs.nixlore.dev>
References: <538314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538314/commits/576870d97cc2081b988a12ca46c4f857dbe7a8bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filter PYTHONPATH source to .py files only, dropping the 6 sibling
.nix files from the closure.

(cherry picked from commit 1b476677762937fc0364a4f37bb9e31aebb61220)
---
 pkgs/applications/editors/vim/plugins/utils/updater.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/updater.nix b/pkgs/applications/editors/vim/plugins/utils/updater.nix
index 2ed61a25c83a..0c77e7ce745c 100644
--- a/pkgs/applications/editors/vim/plugins/utils/updater.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/updater.nix
@@ -43,7 +43,7 @@ buildPythonApplication {
         neovim-unwrapped
         nurl
       ]
-    }" --prefix PYTHONPATH : "${./.}" )
+    }" --prefix PYTHONPATH : "${lib.sources.sourceByGlobs ./. [ "**/*.py" ]}" )
     wrapPythonPrograms
   '';
 
