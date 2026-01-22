From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPluginsUpdater: don't define `passthru.updateScript`
Date: Thu, 22 Jan 2026 19:28:52 +0000
Message-ID: <482782.patch.9d5ea8a21219@nixpkgs.nixlore.dev>
In-Reply-To: <482782@nixpkgs.nixlore.dev>
References: <482782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482782/commits/9d5ea8a21219822b185eadd6c766916f1589b3cc
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/utils/updater.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/updater.nix b/pkgs/applications/editors/vim/plugins/utils/updater.nix
index de950ab70b48..82cbb7a923ba 100644
--- a/pkgs/applications/editors/vim/plugins/utils/updater.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/updater.nix
@@ -6,8 +6,6 @@
   nix-prefetch-git,
   nurl,
   python3Packages,
-  vimPluginsUpdater,
-  writeShellScript,
 
   # optional
   neovim-unwrapped,
@@ -51,10 +49,5 @@ buildPythonApplication {
     export PYTHONPATH=pkgs/applications/editors/vim/plugins:$PYTHONPATH
   '';
 
-  passthru.updateScript = writeShellScript "updateScript" ''
-    # don't saturate the update bot connection
-    ${lib.getExe vimPluginsUpdater} --proc 2 update
-  '';
-
   meta.mainProgram = "vim-plugins-updater";
 }
