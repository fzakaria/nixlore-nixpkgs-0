From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/hickory-dns: Use systemd Type=notify for watchdog functionality
Date: Sun, 19 Apr 2026 21:58:26 +0000
Message-ID: <511575.patch.19f22fd03510@nixpkgs.nixlore.dev>
In-Reply-To: <511575@nixpkgs.nixlore.dev>
References: <511575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511575/commits/19f22fd035109105d5ebbc9df76c242e091a9a1a
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/hickory-dns.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/hickory-dns.nix b/nixos/modules/services/networking/hickory-dns.nix
index 3763aff89a7d..78cf04c8ea42 100644
--- a/nixos/modules/services/networking/hickory-dns.nix
+++ b/nixos/modules/services/networking/hickory-dns.nix
@@ -178,7 +178,8 @@ in
           ''
             ${lib.getExe cfg.package} --config ${cfg.configFile} ${flagsStr}
           '';
-        Type = "simple";
+        Type = "notify";
+        WatchdogSec = 30;
         Restart = "on-failure";
         RestartSec = "10s";
         DynamicUser = true;
@@ -204,7 +205,11 @@ in
         ProtectProc = "invisible";
         ProtectSystem = "full";
         RemoveIPC = true;
-        RestrictAddressFamilies = [ "AF_INET AF_INET6" ];
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
         RestrictNamespaces = true;
         RestrictSUIDSGID = true;
         SystemCallArchitectures = "native";
