From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/music-assistant: do not loose --config default flag when supplying custom flags via extraOptions
Date: Sun, 12 Jul 2026 20:13:04 +0000
Message-ID: <541175.patch.37c21819560c@nixpkgs.nixlore.dev>
In-Reply-To: <541175@nixpkgs.nixlore.dev>
References: <541175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541175/commits/37c21819560cbd876e7de5bb504d05b81c222c8e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/music-assistant.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index be69ad9ba057..0155698bfb72 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -1,6 +1,7 @@
 {
   config,
   lib,
+  options,
   pkgs,
   utils,
   ...
@@ -117,7 +118,11 @@ in
         };
       };
 
-      music-assistant.providers = cfg.package.providersBuiltins;
+      music-assistant = {
+        # do not loose --config default flag when supplying custom flags and loose the database
+        extraOptions = options.services.music-assistant.extraOptions.default;
+        providers = cfg.package.providersBuiltins;
+      };
     };
 
     systemd.services.music-assistant = {
