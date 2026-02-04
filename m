From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vimPlugins: deprecations warn
Date: Wed, 04 Feb 2026 16:48:45 +0000
Message-ID: <486970.patch.46c608ea6434@nixpkgs.nixlore.dev>
In-Reply-To: <486970@nixpkgs.nixlore.dev>
References: <486970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486970/commits/46c608ea6434fef3e312e57b72bcd86be7aba5d5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/aliases.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
index 66dd58185a5e..6dd117aad018 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -29,7 +29,10 @@ let
     ) aliases;
 
   deprecations = lib.mapAttrs (
-    old: info: throw "${old} was renamed to ${info.new} on ${info.date}. Please update to ${info.new}."
+    old: info:
+    lib.warnOnInstantiate "'vimPlugins.${old}' was renamed to 'vimPlugins.${info.new}' on ${info.date}. Please update to 'vimPlugins.${info.new}'." (
+      builtins.getAttr info.new prev
+    )
   ) (lib.importJSON ./deprecated.json);
 
 in
