From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPluginsUpdater: fix missing fetchgit
Date: Fri, 16 Jan 2026 16:35:21 +0000
Message-ID: <480746.patch.de37af508660@nixpkgs.nixlore.dev>
In-Reply-To: <480746@nixpkgs.nixlore.dev>
References: <480746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480746/commits/de37af5086608676488020d2a5834300f4720075
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchFromGitea -> fetchgit and remove useless `buildNeovimPlugin` we'll
handle that in overrides.nix

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/utils/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/update.py b/pkgs/applications/editors/vim/plugins/utils/update.py
index c167f0a92386..3590a0f1c3cd 100755
--- a/pkgs/applications/editors/vim/plugins/utils/update.py
+++ b/pkgs/applications/editors/vim/plugins/utils/update.py
@@ -82,8 +82,8 @@ class VimEditor(nixpkgs_plugin_update.Editor):
                 {
                   lib,
                   buildVimPlugin,
-                  buildNeovimPlugin,
                   fetchFromGitHub,
+                  fetchgit,
                 }:
 
                 final: prev: {
