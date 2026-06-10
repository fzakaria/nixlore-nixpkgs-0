From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/languagetool: refactor
Date: Wed, 10 Jun 2026 11:54:09 +0000
Message-ID: <530324.patch.9e371c55890a@nixpkgs.nixlore.dev>
In-Reply-To: <530324@nixpkgs.nixlore.dev>
References: <530324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530324/commits/9e371c55890a7263557cdddd7aa5edeb3981e283
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the systemd service's `ExecStart` command line from an argument
list to omit line continuation with backslashes.
---
 nixos/modules/services/misc/languagetool.nix | 22 +++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
index 21ad24ed55a9..65883bd24482 100644
--- a/nixos/modules/services/misc/languagetool.nix
+++ b/nixos/modules/services/misc/languagetool.nix
@@ -93,16 +93,18 @@ in
         ];
         ProtectHome = "yes";
         Restart = "on-failure";
-        ExecStart = ''
-          ${lib.getExe cfg.package.jre} \
-            -cp ${cfg.package}/share/languagetool-server.jar \
-            ${toString cfg.jvmOptions} \
-            org.languagetool.server.HTTPServer \
-              --port ${toString cfg.port} \
-              ${lib.optionalString cfg.public "--public"} \
-              ${lib.optionalString (cfg.allowOrigin != null) "--allow-origin ${cfg.allowOrigin}"} \
-              "--config" ${settingsFormat.generate "languagetool.conf" cfg.settings}
-        '';
+        ExecStart = lib.concatStringsSep " " (
+          [
+            (lib.getExe cfg.package.jre)
+            "-cp ${cfg.package}/share/languagetool-server.jar"
+            (toString cfg.jvmOptions)
+            "org.languagetool.server.HTTPServer"
+            "--config ${settingsFormat.generate "languagetool.conf" cfg.settings}"
+            "--port ${toString cfg.port}"
+          ]
+          ++ lib.optional cfg.public "--public"
+          ++ lib.optional (cfg.allowOrigin != null) "--allow-origin ${cfg.allowOrigin}"
+        );
       };
     };
   };
