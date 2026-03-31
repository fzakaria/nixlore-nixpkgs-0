From: "Simon Benezan" <simon@benezan.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pufferpanel: prepare for pufferpanel v3
Date: Tue, 31 Mar 2026 13:33:30 +0000
Message-ID: <505351.patch.73c0994f18bd@nixpkgs.nixlore.dev>
In-Reply-To: <505351@nixpkgs.nixlore.dev>
References: <505351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505351/commits/73c0994f18bdef444e0efc9f8b110a8eae753e73
X-GitHub-Login: Frooastside
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>

ProtectKernelTunables true -> false because starting with version 3 pufferpanel needs access to /proc/kallsyms

password length requirements changed to 8 <= length <= 72

PUFFER_SECURITY_DISABLEUNSHARE -> true because pufferpanel now uses unshare for shell commands, which does not work within the hardened systemd unit
---
 nixos/modules/services/misc/pufferpanel.nix |  2 +-
 nixos/tests/pufferpanel.nix                 | 23 +++++++++++----------
 2 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
index eb070f0767c2..2bdf2b278915 100644
--- a/nixos/modules/services/misc/pufferpanel.nix
+++ b/nixos/modules/services/misc/pufferpanel.nix
@@ -167,7 +167,7 @@ in
         ProtectControlGroups = true;
         ProtectKernelLogs = true;
         ProtectKernelModules = true;
-        ProtectKernelTunables = true;
+        ProtectKernelTunables = false; # needs access to /proc/kallsyms
         PrivateUsers = true;
         PrivateDevices = true;
         RestrictRealtime = true;
diff --git a/nixos/tests/pufferpanel.nix b/nixos/tests/pufferpanel.nix
index 0b695a57d266..9a669d3856a8 100644
--- a/nixos/tests/pufferpanel.nix
+++ b/nixos/tests/pufferpanel.nix
@@ -9,31 +9,35 @@
       environment.systemPackages = [ pkgs.pufferpanel ];
       services.pufferpanel = {
         enable = true;
-        extraPackages = [ pkgs.netcat ];
+        extraPackages = [
+          pkgs.netcat
+          pkgs.bash
+        ];
         environment = {
           PUFFER_PANEL_REGISTRATIONENABLED = "false";
           PUFFER_PANEL_SETTINGS_COMPANYNAME = "NixOS";
+          PUFFER_SECURITY_DISABLEUNSHARE = "true"; # does not work with our hardening
         };
       };
     };
 
   testScript = ''
-    import shlex
     import json
 
     curl = "curl --fail-with-body --silent"
     baseURL = "http://localhost:8080"
     adminName = "admin"
     adminEmail = "admin@nixos.org"
-    adminPass = "admin"
+    adminPass = "admin1234"
     adminCreds = json.dumps({
       "email": adminEmail,
       "password": adminPass,
     })
     stopCode = 9 # SIGKILL
     serverPort = 1337
+    serverName = "netcat"
     serverDefinition = json.dumps({
-      "name": "netcat",
+      "name": serverName,
       "node": 0,
       "users": [
         adminName,
@@ -64,14 +68,11 @@
 
     machine.succeed(f"pufferpanel --workDir /var/lib/pufferpanel user add --admin --name {adminName} --email {adminEmail} --password {adminPass}")
 
-    resp = json.loads(machine.succeed(f"{curl} -d '{adminCreds}' {baseURL}/auth/login"))
-    assert "servers.admin" in resp["scopes"], "User is not administrator"
-    token = resp["session"]
-    authHeader = shlex.quote(f"Authorization: Bearer {token}")
+    resp = json.loads(machine.succeed(f"{curl} -c cookie.txt -d '{adminCreds}' {baseURL}/auth/login"))
+    assert "admin" in resp["scopes"], "User is not administrator"
 
-    resp = json.loads(machine.succeed(f"{curl} -H {authHeader} -H 'Content-Type: application/json' -d '{serverDefinition}' {baseURL}/api/servers"))
-    serverID = resp["id"]
-    machine.succeed(f"{curl} -X POST -H {authHeader} {baseURL}/proxy/daemon/server/{serverID}/start")
+    resp = json.loads(machine.succeed(f"{curl} -X PUT -b cookie.txt -H 'Content-Type: application/json' -d '{serverDefinition}' {baseURL}/api/servers/{serverName}"))
+    machine.succeed(f"{curl} -X POST -b cookie.txt {baseURL}/api/servers/{serverName}/start")
     machine.wait_for_open_port(serverPort)
   '';
 }
