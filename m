From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prosody: fix empty config check output, fix some errors which are not fatal
Date: Fri, 01 Aug 2025 03:18:28 +0000
Message-ID: <430016.patch.a5e26447d766@nixpkgs.nixlore.dev>
In-Reply-To: <430016@nixpkgs.nixlore.dev>
References: <430016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430016/commits/a5e26447d766a5ec05e7f5d59c021d1d000c2f39
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/prosody.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 40ae4c647760..468549281fc8 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -956,14 +956,18 @@ in
 
     environment.etc."prosody/prosody.cfg.lua".source =
       if cfg.checkConfig then
-        pkgs.runCommandLocal "prosody.cfg.lua-checked"
+        pkgs.runCommandLocal "prosody.cfg.lua"
           {
             nativeBuildInputs = [ cfg.package ];
           }
           ''
             cp ${configFile} prosody.cfg.lua
+            # Replace the hardcoded path to cacerts with one that is accessible in the build sandbox
+            sed 's|/etc/ssl/certs/ca-bundle.crt|${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt|' -i prosody.cfg.lua
+            # For some reason prosody hard fails to "find" certificates when this directory does not exist
+            mkdir certs
             prosodyctl --config ./prosody.cfg.lua check config
-            touch $out
+            cp prosody.cfg.lua $out
           ''
       else
         configFile;
