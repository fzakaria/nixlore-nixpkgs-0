From: "david" <david@glaesle.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kavita: fix ShellCheck warning in preStart
Date: Tue, 08 Dec 2026 15:58:50 +0000
Message-ID: <599422.patch.af2ca520d10b@nixpkgs.nixlore.dev>
In-Reply-To: <599422@nixpkgs.nixlore.dev>
References: <599422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599422/commits/af2ca520d10b71b71896c2e143b0cc87edbb6131
X-GitHub-Login: dav354
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/kavita.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
index 4ef2e741244c..95fd87a17a36 100644
--- a/nixos/modules/services/web-apps/kavita.nix
+++ b/nixos/modules/services/web-apps/kavita.nix
@@ -133,8 +133,8 @@ in
       + lib.concatStringsSep "\n" (
         lib.mapAttrsToList (key: val: ''
           ${lib.getExe pkgs.replace-secret} '@${key}@' \
-            ''${CREDENTIALS_DIRECTORY}/${key} \
-            ${cfg.dataDir}/config/appsettings.json'') cfg.credentials
+            "''${CREDENTIALS_DIRECTORY}/${key}" \
+            "${cfg.dataDir}/config/appsettings.json"'') cfg.credentials
       );
       serviceConfig = {
         WorkingDirectory = cfg.dataDir;
