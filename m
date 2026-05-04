From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/turn-rs: fix
Date: Mon, 04 May 2026 11:12:34 +0000
Message-ID: <516459.patch.72336f2367bd@nixpkgs.nixlore.dev>
In-Reply-To: <516459@nixpkgs.nixlore.dev>
References: <516459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516459/commits/72336f2367bd6a7c0b4ab1ca7968ba81b8358d6b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/turn-rs.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/turn-rs.nix b/nixos/tests/turn-rs.nix
index 4404a50f52d9..a7237c87cd7b 100644
--- a/nixos/tests/turn-rs.nix
+++ b/nixos/tests/turn-rs.nix
@@ -23,23 +23,23 @@
           USER_1_CREDS="foobar"
         '';
         settings = {
-          turn = {
+          server = {
             realm = "localhost";
             interfaces = [
               {
                 transport = "udp";
-                bind = "127.0.0.1:3478";
+                listen = "127.0.0.1:3478";
                 external = "127.0.0.1:3478";
               }
               {
                 transport = "tcp";
-                bind = "127.0.0.1:3478";
+                listen = "127.0.0.1:3478";
                 external = "127.0.0.1:3478";
               }
             ];
           };
 
-          auth.static_credentials.user1 = "$USER_1_CREDS";
+          auth."static-credentials".user1 = "$USER_1_CREDS";
         };
       };
     };
@@ -47,15 +47,20 @@
 
   testScript = # python
     ''
-      import json
-
       start_all()
       server.wait_for_unit('turn-rs.service')
-      server.wait_for_open_port(3000, "127.0.0.1")
+      server.wait_for_open_port(3478, "127.0.0.1")
 
-      info = server.succeed('curl http://localhost:3000/info')
-      jsonInfo = json.loads(info)
-      assert len(jsonInfo['interfaces']) == 2, f'Interfaces doesn\'t contain two entries:\n{json.dumps(jsonInfo, indent=2)}'
+      base = (
+          "${pkgs.coturn}/bin/turnutils_uclient"
+          " -L 127.0.0.1 -e 127.0.0.1 -u user1 -w foobar -X -y -t"
+      )
+      for extra in ["", "-s", "-t", "-t -s"]:
+          out = server.succeed(f"{base} {extra} 127.0.0.1")
+          assert "ERROR" not in out, f"turnutils_uclient errors:\n{out}"
+          assert "Total lost packets 0 (0.000000%)" in out, (
+              f"turnutils_uclient reported packet loss or did not finish:\n{out}"
+          )
 
       config = server.succeed('cat /run/turn-rs/config.toml')
       assert 'foobar' in config, f'Secrets are not properly injected:\n{config}'
