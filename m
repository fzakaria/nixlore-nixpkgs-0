From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/friate: migrate to container test
Date: Thu, 28 May 2026 15:25:10 +0000
Message-ID: <525238.patch.660ebbfb0de1@nixpkgs.nixlore.dev>
In-Reply-To: <525238@nixpkgs.nixlore.dev>
References: <525238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525238/commits/660ebbfb0de1686f00307da2bb2736d0c57f6f46
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/frigate.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/frigate.nix b/nixos/tests/frigate.nix
index cb8e8182bef7..10712387f421 100644
--- a/nixos/tests/frigate.nix
+++ b/nixos/tests/frigate.nix
@@ -8,7 +8,7 @@
   name = "frigate";
   meta = { inherit (pkgs.frigate.meta) maintainers; };
 
-  nodes = {
+  containers = {
     machine = {
       services.frigate = {
         enable = true;
@@ -67,13 +67,13 @@
     password = machine.execute("journalctl -u frigate.service -o cat | grep -oP '([a-f0-9]{32})'")[1]
 
     # login and store session
-    machine.log(machine.succeed(f"http --check-status --session=frigate post http://localhost/api/login user=admin password={password}"))
+    machine.log(machine.succeed(f"http --ignore-stdin --check-status --session=frigate post http://localhost/api/login user=admin password={password}"))
 
     # make authenticated api request
-    machine.log(machine.succeed("http --check-status --session=frigate get http://localhost/api/version"))
+    machine.log(machine.succeed("http --ignore-stdin --check-status --session=frigate get http://localhost/api/version"))
 
     # make unauthenticated api request
-    machine.log(machine.succeed("http --check-status get http://localhost:5000/api/version"))
+    machine.log(machine.succeed("http --ignore-stdin --check-status get http://localhost:5000/api/version"))
 
     # wait for a recording to appear
     machine.wait_for_file("/var/cache/frigate/test@*.mp4")
