From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/34] vdr: lib.flatten map -> lib.concatMap
Date: Sun, 26 Oct 2025 11:13:09 +0000
Message-ID: <455788.patch.ad1375f3e7d6@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/ad1375f3e7d65f1c8c22f6498022415be83969ba
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/vdr/wrapper.nix b/pkgs/applications/video/vdr/wrapper.nix
index 9680d4ad3c2e..65e4d328e916 100644
--- a/pkgs/applications/video/vdr/wrapper.nix
+++ b/pkgs/applications/video/vdr/wrapper.nix
@@ -9,7 +9,7 @@ let
 
   makeXinePluginPath = l: lib.concatStringsSep ":" (map (p: "${p}/lib/xine/plugins") l);
 
-  requiredXinePlugins = lib.flatten (map (p: p.passthru.requiredXinePlugins or [ ]) plugins);
+  requiredXinePlugins = lib.concatMap (p: p.passthru.requiredXinePlugins or [ ]) plugins;
 
 in
 symlinkJoin {
