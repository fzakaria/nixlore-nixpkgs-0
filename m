From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mobilizon: Allow for PostgreSQL >= 18 again, since the problem got fixed in Mobilizon 5.3.0
Date: Thu, 26 Nov 2026 15:42:44 +0000
Message-ID: <593695.patch.be710c3b0d77@nixpkgs.nixlore.dev>
In-Reply-To: <593695@nixpkgs.nixlore.dev>
References: <593695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593695/commits/be710c3b0d77b0b155da462f3f94c11d1b6bc8b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2daa146f3d5c2789ef48fa8ea47fddbf9fc661c)
---
 nixos/modules/services/web-apps/mobilizon.nix | 4 ----
 nixos/tests/mobilizon.nix                     | 5 +----
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
index 835e45f84baf..9421e0d361bd 100644
--- a/nixos/modules/services/web-apps/mobilizon.nix
+++ b/nixos/modules/services/web-apps/mobilizon.nix
@@ -241,10 +241,6 @@ in
           );
         message = "Setting the IP mobilizon listens on is only possible when the nginx config is not used, as it is hardcoded there.";
       }
-      {
-        assertion = lib.versionOlder config.services.postgresql.finalPackage.version "18";
-        message = "Mobilizon currently doesn't support PostgreSQL versions above 18. See https://framagit.org/kaihuri/mobilizon/-/work_items/2070 for the upstream issue.";
-      }
     ];
 
     services.mobilizon.settings = {
diff --git a/nixos/tests/mobilizon.nix b/nixos/tests/mobilizon.nix
index 2f84a9e7c9f2..31c7b6652312 100644
--- a/nixos/tests/mobilizon.nix
+++ b/nixos/tests/mobilizon.nix
@@ -12,7 +12,7 @@ in
   ];
 
   nodes.server =
-    { pkgs, ... }:
+    { ... }:
     {
       services.mobilizon = {
         enable = true;
@@ -36,9 +36,6 @@ in
       };
 
       networking.hosts."::1" = [ mobilizonDomain ];
-
-      # https://framagit.org/kaihuri/mobilizon/-/work_items/2070
-      services.postgresql.package = pkgs.postgresql_17;
     };
 
   testScript = ''
