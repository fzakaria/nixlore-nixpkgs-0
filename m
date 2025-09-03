From: "Frede Braendstrup" <frederikbraendstrup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.perfanno-nvim: remove gperf dependency
Date: Wed, 03 Sep 2025 07:01:13 +0000
Message-ID: <439772.patch.c9e5d6c3d8ce@nixpkgs.nixlore.dev>
In-Reply-To: <439772@nixpkgs.nixlore.dev>
References: <439772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439772/commits/c9e5d6c3d8ce34f7086808d24f010cec64c8fe04
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gperf is not a hard dependency, and it would be incorrect to require
gperf be installed via nix on a non nixos system.
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a6b3d06c1468..55e24275b3ce 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2910,8 +2910,6 @@ assertNoAdditions {
   });
 
   perfanno-nvim = super.perfanno-nvim.overrideAttrs (old: {
-    dependencies = [ gperf ];
-
     meta = old.meta // {
       maintainers = with lib.maintainers; [ fredeb ];
     };
