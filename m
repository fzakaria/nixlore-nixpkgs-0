From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/immich: align acceleration changes with current module
Date: Tue, 05 May 2026 19:10:42 +0000
Message-ID: <516980.patch.de8d44337397@nixpkgs.nixlore.dev>
In-Reply-To: <516980@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980/commits/de8d44337397df0cc258faf56dd56d2634795161
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the acceleration proposal scoped against current upstream source by
retaining its PostgreSQL port handling and current VM fixture. The two
resulting files match the prepared refresh at f587b6ba65d4, whose upstream
parent is 3e9df8a9d74d; that parent still matches current upstream for these
files. This leaves only acceleration options and the machine-learning ping
assertion in the proposal.

Assisted-by: OpenAI GPT-6.1 Sol
---
 nixos/modules/services/web-apps/immich.nix | 6 ++++--
 nixos/tests/web-apps/immich.nix            | 6 +++++-
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 0a07498358bb..ad890f6013d4 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -407,7 +407,7 @@ in
         in
         [
           ''
-            ${lib.getExe' cfg.database.package "psql"} -d "${cfg.database.name}" -f "${sqlFile}"
+            ${lib.getExe' cfg.database.package "psql"} -p "${toString cfg.database.port}" -d "${cfg.database.name}" -f "${sqlFile}"
           ''
         ];
     };
@@ -426,7 +426,9 @@ in
       let
         postgresEnv =
           if isPostgresUnixSocket then
-            { DB_URL = "postgresql:///${cfg.database.name}?host=${cfg.database.host}"; }
+            {
+              DB_URL = "postgresql:///${cfg.database.name}?host=${cfg.database.host}&port=${toString cfg.database.port}";
+            }
           else
             {
               DB_HOSTNAME = cfg.database.host;
diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
index b376cddd5af3..222e7cbd7060 100644
--- a/nixos/tests/web-apps/immich.nix
+++ b/nixos/tests/web-apps/immich.nix
@@ -8,7 +8,7 @@
       # These tests need a little more juice
       virtualisation = {
         cores = 2;
-        memorySize = 2048;
+        memorySize = 4096;
         diskSize = 4096;
       };
 
@@ -17,6 +17,7 @@
       services.immich = {
         enable = true;
         environment.IMMICH_LOG_LEVEL = "verbose";
+        host = ""; # all interfaces (example from module option)
         settings = {
           backup.database = {
             enabled = true;
@@ -47,6 +48,9 @@
     machine.succeed("curl --fail http://localhost:2283/")
     machine.succeed("curl --fail http://localhost:3003/ping")
 
+    with subtest("verify listening to any IP (i.e. v4 & v6)"):
+      machine.succeed("ss -tln | grep -F '*:2283'")
+
     machine.succeed("""
       curl -f --json '{ "email": "test@example.com", "name": "Admin", "password": "admin" }' http://localhost:2283/api/auth/admin-sign-up
     """)
