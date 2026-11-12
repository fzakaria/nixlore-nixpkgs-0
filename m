From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-appservice-irc: avoid using passAsFile
Date: Thu, 12 Nov 2026 11:31:25 +0000
Message-ID: <587145.patch.225db91b0d08@nixpkgs.nixlore.dev>
In-Reply-To: <587145@nixpkgs.nixlore.dev>
References: <587145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587145/commits/225db91b0d08ea1add4092e17a9575fadfb6c40d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

passAsFile no longer works when structuredAttrs are enabled; prepare for this.
---
 nixos/modules/services/matrix/appservice-irc.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/matrix/appservice-irc.nix b/nixos/modules/services/matrix/appservice-irc.nix
index 35bf435ea80d..b735cf34dcfa 100644
--- a/nixos/modules/services/matrix/appservice-irc.nix
+++ b/nixos/modules/services/matrix/appservice-irc.nix
@@ -10,7 +10,8 @@ let
   pkg = pkgs.matrix-appservice-irc;
   bin = "${pkg}/bin/matrix-appservice-irc";
 
-  jsonType = (pkgs.formats.json { }).type;
+  jsonFormat = pkgs.formats.json { };
+  jsonType = jsonFormat.type;
 
   configFile =
     pkgs.runCommand "matrix-appservice-irc.yml"
@@ -22,8 +23,7 @@ let
         ];
         preferLocalBuild = true;
 
-        config = builtins.toJSON cfg.settings;
-        passAsFile = [ "config" ];
+        configPath = jsonFormat.generate "config.json" cfg.settings;
       }
       ''
         # The schema is given as yaml, we need to convert it to json
