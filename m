From: "azrdev" <azrdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/spotifyd: add `package` option
Date: Wed, 04 Feb 2026 20:39:08 +0000
Message-ID: <487037.patch.8cc95767a246@nixpkgs.nixlore.dev>
In-Reply-To: <487037@nixpkgs.nixlore.dev>
References: <487037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487037/commits/8cc95767a246ec2763ae9fdf4a833d02ab182262
X-GitHub-Login: azrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spotify service changes frequently break spotifyd. Using newer releases
from upstream requires overlaying the module too, even though it rarely
changes package. This change should allow using newer spotifyd builds (e.g.
from nixos-unstable) without having to overlay the module in the current
(e.g. nixos stable) system.
---
 nixos/modules/services/audio/spotifyd.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index 2264d7c39c6b..74cc60fce0f7 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -23,6 +23,8 @@ in
     services.spotifyd = {
       enable = lib.mkEnableOption "spotifyd, a Spotify playing daemon";
 
+      package = lib.mkPackageOption pkgs "spotifyd" { };
+
       config = lib.mkOption {
         default = "";
         type = lib.types.lines;
@@ -43,6 +45,7 @@ in
           <https://docs.spotifyd.rs/configuration/index.html#config-file>.
         '';
       };
+
     };
   };
 
@@ -64,7 +67,7 @@ in
       description = "spotifyd, a Spotify playing daemon";
       environment.SHELL = "/bin/sh";
       serviceConfig = {
-        ExecStart = "${pkgs.spotifyd}/bin/spotifyd --no-daemon --cache-path /var/cache/spotifyd --config-path ${spotifydConf}";
+        ExecStart = "${cfg.package}/bin/spotifyd --no-daemon --cache-path /var/cache/spotifyd --config-path ${spotifydConf}";
         Restart = "always";
         RestartSec = 12;
         DynamicUser = true;
