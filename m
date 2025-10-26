From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] weechat: lib.concatStringsSep lib.foldl -> lib.concatMapStringsSep
Date: Sun, 26 Oct 2025 11:13:04 +0000
Message-ID: <455792.patch.65a665a9f0b5@nixpkgs.nixlore.dev>
In-Reply-To: <455792@nixpkgs.nixlore.dev>
References: <455792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455792/commits/65a665a9f0b57a90a1b39a3f4fe439dae28ad109
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/weechat/wrapper.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/wrapper.nix b/pkgs/applications/networking/irc/weechat/wrapper.nix
index 1ac3a3dc006d..a839aa9da2c9 100644
--- a/pkgs/applications/networking/irc/weechat/wrapper.nix
+++ b/pkgs/applications/networking/irc/weechat/wrapper.nix
@@ -86,9 +86,7 @@ let
 
           mkScript = drv: lib.forEach drv.scripts (script: "/script load ${drv}/share/${script}");
 
-          scripts = builtins.concatStringsSep ";" (
-            lib.foldl (scripts: drv: scripts ++ mkScript drv) [ ] (config.scripts or [ ])
-          );
+          scripts = lib.concatMapStringsSep ";" mkScript (config.scripts or [ ]);
         in
         "${scripts};${init}";
 
