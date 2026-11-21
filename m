From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tests/podman: speed up tests
Date: Sat, 21 Nov 2026 15:36:01 +0000
Message-ID: <591360.patch.391d9e33663c@nixpkgs.nixlore.dev>
In-Reply-To: <591360@nixpkgs.nixlore.dev>
References: <591360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591360/commits/391d9e33663c83584a50a3db7c7f773ce747549e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Start VMs in parallel
- Replace `sleep 10` with `catatonit -P`, which handles stop signals properly
- Use SIGINT as stop signal for python's web server
---
 nixos/tests/podman/default.nix        | 30 +++++++++++++--------------
 nixos/tests/podman/dns.nix            |  4 ++--
 nixos/tests/podman/tls-ghostunnel.nix |  2 +-
 3 files changed, 17 insertions(+), 19 deletions(-)

diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 536036b48716..30dd2c7a6564 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -6,7 +6,7 @@ let
 
     [Container]
     Image=localhost/scratchimg:latest
-    Exec=bash -c 'trap exit SIGTERM SIGINT; while true; do sleep 1; done'
+    Exec=${lib.getExe pkgs.catatonit} -P
     ContainerName=quadlet
     Volume=/nix/store:/nix/store
     Volume=/run/current-system/sw/bin:/bin
@@ -44,6 +44,7 @@ in
 
         users.users.alice = {
           isNormalUser = true;
+          uid = 1000;
         };
       };
     docker =
@@ -85,17 +86,14 @@ in
         return f"su {user} -l -c {cmd}"
 
 
-    rootful.wait_for_unit("sockets.target")
-    rootful_runc.wait_for_unit("sockets.target")
-    rootless.wait_for_unit("sockets.target")
-    docker.wait_for_unit("sockets.target")
-    docker_compat.wait_for_unit("sockets.target")
     start_all()
+    for machine in machines:
+        machine.wait_for_unit("sockets.target")
 
     with subtest("Run container as root with crun"):
         rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
         rootful.succeed(
-            "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+            "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store scratchimg ${lib.getExe pkgs.catatonit} -P"
         )
         rootful.succeed("podman ps | grep sleeping")
         rootful.succeed("podman stop sleeping")
@@ -104,7 +102,7 @@ in
     with subtest("Run container as root with the default backend"):
         rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
         rootful.succeed(
-            "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+            "podman run -d --name=sleeping -v /nix/store:/nix/store scratchimg ${lib.getExe pkgs.catatonit} -P"
         )
         rootful.succeed("podman ps | grep sleeping")
         rootful.succeed("podman stop sleeping")
@@ -113,14 +111,14 @@ in
     with subtest("runc is not available by default"):
         rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
         out = rootful.fail(
-            "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10 2>&1"
+            "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store scratchimg ${lib.getExe pkgs.catatonit} -P 2>&1"
         )
         t.assertIn("no valid executable found for OCI runtime runc", out)
 
     with subtest("Run container as root with runc"):
         rootful_runc.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
         rootful_runc.succeed(
-            "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+            "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store scratchimg ${lib.getExe pkgs.catatonit} -P"
         )
         rootful_runc.succeed("podman ps | grep sleeping")
         rootful_runc.succeed("podman stop sleeping")
@@ -129,13 +127,13 @@ in
     # start systemd session for rootless
     rootless.succeed("loginctl enable-linger alice")
     rootless.succeed(su_cmd("whoami"))
-    rootless.sleep(1)
+    rootless.wait_for_unit("user@1000.service")
 
     with subtest("Run container rootless with crun"):
         rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
         rootless.succeed(
             su_cmd(
-                "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+                "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store scratchimg ${lib.getExe pkgs.catatonit} -P"
             )
         )
         rootless.succeed(su_cmd("podman ps | grep sleeping"))
@@ -146,7 +144,7 @@ in
         rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
         rootless.succeed(
             su_cmd(
-                "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+                "podman run -d --name=sleeping -v /nix/store:/nix/store scratchimg ${lib.getExe pkgs.catatonit} -P"
             )
         )
         rootless.succeed(su_cmd("podman ps | grep sleeping"))
@@ -157,7 +155,7 @@ in
         rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
         rootless.succeed(
             su_cmd(
-                "podman run -d -p 9000:8888 --name=rootlessport -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8888"
+                "podman run -d -p 9000:8888 --stop-signal=SIGINT --name=rootlessport -v /nix/store:/nix/store -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8888"
             )
         )
         rootless.succeed(su_cmd("podman ps | grep rootlessport"))
@@ -189,7 +187,7 @@ in
     with subtest("Run container via docker cli"):
         docker.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
         docker.succeed(
-          "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin localhost/scratchimg /bin/sleep 10"
+          "docker run -d --name=sleeping -v /nix/store:/nix/store localhost/scratchimg ${lib.getExe pkgs.catatonit} -P"
         )
         docker.succeed("docker ps | grep sleeping")
         docker.succeed("podman ps | grep sleeping")
@@ -213,7 +211,7 @@ in
     with subtest("Docker compat works"):
         docker_compat.succeed("tar cv --files-from /dev/null | docker import - scratchimg")
         docker_compat.succeed(
-          "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin localhost/scratchimg /bin/sleep 10"
+          "docker run -d --name=sleeping -v /nix/store:/nix/store localhost/scratchimg ${lib.getExe pkgs.catatonit} -P"
         )
         docker_compat.succeed("docker ps | grep sleeping")
         docker_compat.succeed("podman ps | grep sleeping")
diff --git a/nixos/tests/podman/dns.nix b/nixos/tests/podman/dns.nix
index a473030ef8ab..908a86751b8a 100644
--- a/nixos/tests/podman/dns.nix
+++ b/nixos/tests/podman/dns.nix
@@ -51,11 +51,11 @@
                 node.succeed(f"podman network create {network} --interface-name {interface}")
 
         node.succeed(
-            f"podman run -d {network_arg} --name=webserver -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8000"
+            f"podman run -d {network_arg} --stop-signal=SIGINT --name=webserver -v /nix/store:/nix/store -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8000"
         )
         node.succeed("podman ps | grep webserver")
         node.wait_until_succeeds(
-            f"podman run --rm {network_arg} --name=client -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg ${pkgs.curl}/bin/curl http://webserver:8000 | grep Testing"
+            f"podman run --rm {network_arg} --name=client -v /nix/store:/nix/store scratchimg ${pkgs.curl}/bin/curl http://webserver:8000 | grep Testing"
         )
         node.succeed("podman stop webserver")
         node.succeed("podman rm webserver")
diff --git a/nixos/tests/podman/tls-ghostunnel.nix b/nixos/tests/podman/tls-ghostunnel.nix
index 66261fa5fc22..18528a2f1fb8 100644
--- a/nixos/tests/podman/tls-ghostunnel.nix
+++ b/nixos/tests/podman/tls-ghostunnel.nix
@@ -127,7 +127,7 @@ in
         podman.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
 
         client.succeed(
-          "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin localhost/scratchimg /bin/sleep 10"
+          "docker run -d --name=sleeping -v /nix/store:/nix/store localhost/scratchimg ${lib.getExe pkgs.catatonit} -P"
         )
         client.succeed("docker ps | grep sleeping")
         podman.succeed("docker ps | grep sleeping")
