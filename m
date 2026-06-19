From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] wip: fiduswriter: prepare for asset generation
Date: Fri, 19 Jun 2026 10:45:33 +0000
Message-ID: <533259.patch.7081051b282f@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/7081051b282fc07c12010d77ea548d5db63ecb92
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

which may be necessary for creating documents.
---
 .../modules/services/web-apps/fiduswriter.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/fiduswriter.nix b/nixos/modules/services/web-apps/fiduswriter.nix
index 9ff49f78ffb3..20f9e392a82c 100644
--- a/nixos/modules/services/web-apps/fiduswriter.nix
+++ b/nixos/modules/services/web-apps/fiduswriter.nix
@@ -52,6 +52,8 @@ in
 
       path = [
         cfg.package
+        pkgs.nodejs # transpile
+        pkgs.rsync
       ];
 
       environment = {
@@ -73,17 +75,22 @@ in
         StateDirectory = "fiduswriter";
         ExecStart = "${cfg.package}/bin/fiduswriter-start";
 
-        Restart = "on-failure";
-        RestartSec = "5s";
+        # Restart = "on-failure";
+        # RestartSec = "5s";
       };
 
       preStart = ''
-        ln -sf "${cfg.package.passthru.frontend}/static-collected" ${stateDir}/static-collected
-        ln -sf "${cfg.package.passthru.frontend}/static-transpile" ${stateDir}/static-transpile
-        ln -sf "${cfg.package.passthru.frontend}/static-libs" ${stateDir}/static-libs
+        rsync -a "${cfg.package.passthru.frontend}/static-collected/" ${stateDir}/static-collected/
+        rsync -a "${cfg.package.passthru.frontend}/static-transpile/" ${stateDir}/static-transpile/
+        rsync -a "${cfg.package.passthru.frontend}/static-libs/" ${stateDir}/static-libs/
 
-        # init db
+        # run migrations and asset generation
         fiduswriter migrate
+        # TODO: needs npm deps ...
+        #fiduswriter transpile
+        #fiduswriter collectstatic --noinput
+
+        # TODO: create only on initial setup
         fiduswriter createsuperuser \
           --username=admin \
           --email=admin@example.com \
