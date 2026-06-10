From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/languagetool: escape 'jvmOptions' and 'allowOrigin'
Date: Wed, 10 Jun 2026 11:54:10 +0000
Message-ID: <530324.patch.3e3aca2969f4@nixpkgs.nixlore.dev>
In-Reply-To: <530324@nixpkgs.nixlore.dev>
References: <530324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530324/commits/3e3aca2969f429af3df2b5ecc233f7e496d9a45d
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/languagetool.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
index 65883bd24482..e0195dcaca6b 100644
--- a/nixos/modules/services/misc/languagetool.nix
+++ b/nixos/modules/services/misc/languagetool.nix
@@ -97,13 +97,13 @@ in
           [
             (lib.getExe cfg.package.jre)
             "-cp ${cfg.package}/share/languagetool-server.jar"
-            (toString cfg.jvmOptions)
+            (lib.escapeShellArgs cfg.jvmOptions)
             "org.languagetool.server.HTTPServer"
             "--config ${settingsFormat.generate "languagetool.conf" cfg.settings}"
             "--port ${toString cfg.port}"
           ]
           ++ lib.optional cfg.public "--public"
-          ++ lib.optional (cfg.allowOrigin != null) "--allow-origin ${cfg.allowOrigin}"
+          ++ lib.optional (cfg.allowOrigin != null) "--allow-origin ${lib.escapeShellArg cfg.allowOrigin}"
         );
       };
     };
