From: "Andrea Ciceri" <andrea@ciceri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/amuled: set amuleapi admin password via stdin
Date: Fri, 30 Oct 2026 21:07:57 +0000
Message-ID: <581135.patch.e36917d77281@nixpkgs.nixlore.dev>
In-Reply-To: <581135@nixpkgs.nixlore.dev>
References: <581135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581135/commits/e36917d77281800b97a9fb2ece0bfc87da67a165
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/amuled.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
index 36ee8180b418..c1e078bbe495 100644
--- a/nixos/modules/services/networking/amuled.nix
+++ b/nixos/modules/services/networking/amuled.nix
@@ -210,8 +210,7 @@ in
       default = null;
       description = ''
         File containing the admin password for amuleapi (REST API and Web UI).
-        It is set with `amuleapi --set-admin-pass` before amuled starts,
-        so it is briefly visible in the process list.
+        It is set with `amuleapi --set-admin-pass-stdin` before amuled starts.
       '';
     };
 
@@ -324,10 +323,9 @@ in
             "${toString cfg.settings.ExternalConnect.ECPort}"
         ''
         + optionalString (!isNull cfg.AmuleApiAdminPasswordFile) ''
-          AMULE_API_PASSWORD=$(cat -- ${lib.escapeShellArg cfg.AmuleApiAdminPasswordFile})
           ${getExe cfg.amuleApiPackage} \
             --config-dir=${lib.escapeShellArg cfg.dataDir} --no-log-file \
-            --set-admin-pass="$AMULE_API_PASSWORD"
+            --set-admin-pass-stdin < ${lib.escapeShellArg cfg.AmuleApiAdminPasswordFile}
         ''
       );
 
