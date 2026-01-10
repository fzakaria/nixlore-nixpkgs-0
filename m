From: "kate" <work@localcc.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unifi: make data directory configurable
Date: Sat, 10 Jan 2026 19:00:11 +0000
Message-ID: <478785.patch.b888221157d5@nixpkgs.nixlore.dev>
In-Reply-To: <478785@nixpkgs.nixlore.dev>
References: <478785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478785/commits/b888221157d51f5b2ee910e11aec92d2bea8e6ef
X-GitHub-Login: localcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows users to store persistent configuration on different volumes.
---
 nixos/modules/services/networking/unifi.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index 50f8f844188a..fab1cf0947c6 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -94,6 +94,14 @@ in
       '';
     };
 
+    services.unifi.dataDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/unifi/data";
+      description = ''
+        Directory used to save all unifi data.
+      '';
+    };
+
   };
 
   config = lib.mkIf cfg.enable {
@@ -215,6 +223,7 @@ in
         BindPaths = [
           "/var/log/unifi:${stateDir}/logs"
           "/run/unifi:${stateDir}/run"
+          "${cfg.dataDir}:${stateDir}/data"
           "${cfg.unifiPackage}/dl:${stateDir}/dl"
           "${cfg.unifiPackage}/lib:${stateDir}/lib"
           "${cfg.mongodbPackage}/bin:${stateDir}/bin"
@@ -230,11 +239,6 @@ in
 
   };
   imports = [
-    (lib.mkRemovedOptionModule [
-      "services"
-      "unifi"
-      "dataDir"
-    ] "You should move contents of dataDir to /var/lib/unifi/data")
     (lib.mkRenamedOptionModule [ "services" "unifi" "openPorts" ] [ "services" "unifi" "openFirewall" ])
   ];
 }
