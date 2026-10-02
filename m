From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.lk-jwt-service: use lk-jwt-service's healthcheck binary
Date: Fri, 02 Oct 2026 16:20:29 +0000
Message-ID: <569498.patch.52434f221e43@nixpkgs.nixlore.dev>
In-Reply-To: <569498@nixpkgs.nixlore.dev>
References: <569498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569498/commits/52434f221e431134f7d703240ce4148ad6e6cf89
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/matrix/lk-jwt-service.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/matrix/lk-jwt-service.nix b/nixos/tests/matrix/lk-jwt-service.nix
index e346b01474eb..924b32025040 100644
--- a/nixos/tests/matrix/lk-jwt-service.nix
+++ b/nixos/tests/matrix/lk-jwt-service.nix
@@ -7,7 +7,7 @@
   name = "lk-jwt-service";
   meta.maintainers = [ lib.maintainers.quadradical ];
 
-  nodes.machine = {
+  nodes.machine = { config, ... }: {
     services.lk-jwt-service = {
       enable = true;
       keyFile = pkgs.writers.writeYAML "keys.yaml" {
@@ -17,11 +17,13 @@
       port = 8000;
     };
     systemd.services.lk-jwt-service.environment.LIVEKIT_FULL_ACCESS_HOMESERVERS = "*";
+
+    environment.systemPackages = [ config.services.lk-jwt-service.package ];
   };
 
   testScript = ''
     machine.wait_for_unit("lk-jwt-service.service")
     machine.wait_for_open_port(8000)
-    machine.succeed('curl 127.0.0.1:8000/sfu/get -sLX POST -o /dev/null -w "%{http_code}" | grep -q "^400"')
+    machine.succeed('env LIVEKIT_JWT_BIND=:8000 healthcheck')
   '';
 }
