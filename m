From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/onlyoffice: service cleanup, modernize
Date: Mon, 30 Mar 2026 09:04:40 +0000
Message-ID: <504934.patch.561ac45430ba@nixpkgs.nixlore.dev>
In-Reply-To: <504934@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934/commits/561ac45430bab1d719583a92b3806aae33e8cd43
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/onlyoffice.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
index 7885d243ea42..c2cc42226a05 100644
--- a/nixos/modules/services/web-apps/onlyoffice.nix
+++ b/nixos/modules/services/web-apps/onlyoffice.nix
@@ -288,7 +288,7 @@ in
         serviceConfig = {
           # needs to be ran wrapped in FHS for now
           # because the default config refers to many FHS paths
-          ExecStart = "${lib.getExe cfg.package.fhs} ${cfg.package.fileconverter}/bin/fileconverter";
+          ExecStart = "${lib.getExe cfg.package.fhs} ${lib.getExe cfg.package.fileconverter}";
           Group = "onlyoffice";
           Restart = "always";
           RuntimeDirectory = "onlyoffice";
@@ -364,7 +364,7 @@ in
                 end
               )
               | .log.filePath = "/run/onlyoffice/config/log4js/production.json"
-              | .FileConverter.converter.x2tPath = "${cfg.package.x2t-with-fonts-and-themes}/bin/x2t"
+              | .FileConverter.converter.x2tPath = "${lib.getExe cfg.package.x2t-with-fonts-and-themes}"
               ' /run/onlyoffice/config/production-linux.json | sponge /run/onlyoffice/config/production-linux.json
 
             chmod u+w /run/onlyoffice/config/log4js/production.json
@@ -394,7 +394,7 @@ in
             NODE_ENV = "production-linux";
           };
           serviceConfig = {
-            ExecStart = "${lib.getExe cfg.package.fhs} ${cfg.package.docservice}/bin/docservice";
+            ExecStart = "${lib.getExe cfg.package.fhs} ${lib.getExe cfg.package.docservice}";
             ExecStartPre = [ onlyoffice-prestart ];
             Group = "onlyoffice";
             Restart = "always";
