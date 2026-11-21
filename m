From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests/podman: migrate to runTest
Date: Sat, 21 Nov 2026 15:36:00 +0000
Message-ID: <591360.patch.0b1a60dc7d2a@nixpkgs.nixlore.dev>
In-Reply-To: <591360@nixpkgs.nixlore.dev>
References: <591360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591360/commits/0b1a60dc7d2ab5c7cdf1bda8c91618d9f4378add
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix             |   7 +-
 nixos/tests/podman/default.nix        | 438 +++++++++++++-------------
 nixos/tests/podman/tls-ghostunnel.nix | 286 +++++++++--------
 3 files changed, 362 insertions(+), 369 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bf784cfdc28f..4a264f802be2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1510,12 +1510,9 @@ in
   plikd = runTest ./plikd.nix;
   plotinus = runTest ./plotinus.nix;
   pocket-id = runTest ./pocket-id.nix;
-  podman = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./podman/default.nix { };
+  podman = runTest ./podman/default.nix;
   podman-dns = runTest ./podman/dns.nix;
-  podman-tls-ghostunnel = handleTestOn [
-    "aarch64-linux"
-    "x86_64-linux"
-  ] ./podman/tls-ghostunnel.nix { };
+  podman-tls-ghostunnel = runTest ./podman/tls-ghostunnel.nix;
   polaris = runTest ./polaris.nix;
   pomerium = handleTestOn [ "x86_64-linux" ] ./pomerium.nix { };
   portmaster = runTest ./portmaster.nix;
diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 0849b290530b..536036b48716 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -1,227 +1,225 @@
-import ../make-test-python.nix (
-  { pkgs, lib, ... }:
-  let
-    quadletContainerFile = pkgs.writeText "quadlet.container" ''
-      [Unit]
-      Description=A test quadlet container
-
-      [Container]
-      Image=localhost/scratchimg:latest
-      Exec=bash -c 'trap exit SIGTERM SIGINT; while true; do sleep 1; done'
-      ContainerName=quadlet
-      Volume=/nix/store:/nix/store
-      Volume=/run/current-system/sw/bin:/bin
-
-      [Install]
-      WantedBy=default.target
-    '';
-  in
-  {
-    name = "podman";
-    meta = {
-      maintainers = lib.teams.podman.members;
-    };
-
-    nodes = {
-      rootful =
-        { pkgs, ... }:
-        {
-          virtualisation.podman.enable = true;
-
-          # hack to ensure that podman built with and without zfs in extraPackages is cached
-          boot.supportedFilesystems = [ "zfs" ];
-          networking.hostId = "00000000";
+{ pkgs, lib, ... }:
+let
+  quadletContainerFile = pkgs.writeText "quadlet.container" ''
+    [Unit]
+    Description=A test quadlet container
+
+    [Container]
+    Image=localhost/scratchimg:latest
+    Exec=bash -c 'trap exit SIGTERM SIGINT; while true; do sleep 1; done'
+    ContainerName=quadlet
+    Volume=/nix/store:/nix/store
+    Volume=/run/current-system/sw/bin:/bin
+
+    [Install]
+    WantedBy=default.target
+  '';
+in
+{
+  name = "podman";
+  meta = {
+    maintainers = lib.teams.podman.members;
+  };
+
+  nodes = {
+    rootful =
+      { pkgs, ... }:
+      {
+        virtualisation.podman.enable = true;
+
+        # hack to ensure that podman built with and without zfs in extraPackages is cached
+        boot.supportedFilesystems = [ "zfs" ];
+        networking.hostId = "00000000";
+      };
+    rootful_runc =
+      { pkgs, ... }:
+      {
+        virtualisation.podman.enable = true;
+        virtualisation.podman.extraRuntimes = [ pkgs.runc ];
+      };
+    rootless =
+      { pkgs, ... }:
+      {
+        virtualisation.podman.enable = true;
+
+        users.users.alice = {
+          isNormalUser = true;
         };
-      rootful_runc =
-        { pkgs, ... }:
-        {
-          virtualisation.podman.enable = true;
-          virtualisation.podman.extraRuntimes = [ pkgs.runc ];
-        };
-      rootless =
-        { pkgs, ... }:
-        {
-          virtualisation.podman.enable = true;
-
-          users.users.alice = {
-            isNormalUser = true;
-          };
-        };
-      docker =
-        { pkgs, ... }:
-        {
-          virtualisation.podman.enable = true;
+      };
+    docker =
+      { pkgs, ... }:
+      {
+        virtualisation.podman.enable = true;
 
-          virtualisation.podman.dockerSocket.enable = true;
+        virtualisation.podman.dockerSocket.enable = true;
 
-          environment.systemPackages = [
-            pkgs.docker-client
-          ];
+        environment.systemPackages = [
+          pkgs.docker-client
+        ];
 
-          users.users.alice = {
-            isNormalUser = true;
-            extraGroups = [ "podman" ];
-          };
+        users.users.alice = {
+          isNormalUser = true;
+          extraGroups = [ "podman" ];
+        };
 
-          users.users.mallory = {
-            isNormalUser = true;
-          };
+        users.users.mallory = {
+          isNormalUser = true;
         };
-      docker_compat =
-        { pkgs, ... }:
-        {
-          virtualisation.podman = {
-            enable = true;
-            dockerCompat = true;
-          };
+      };
+    docker_compat =
+      { pkgs, ... }:
+      {
+        virtualisation.podman = {
+          enable = true;
+          dockerCompat = true;
         };
-    };
-
-    testScript = ''
-      import shlex
-
-
-      def su_cmd(cmd, user = "alice"):
-          cmd = shlex.quote(cmd)
-          return f"su {user} -l -c {cmd}"
-
-
-      rootful.wait_for_unit("sockets.target")
-      rootful_runc.wait_for_unit("sockets.target")
-      rootless.wait_for_unit("sockets.target")
-      docker.wait_for_unit("sockets.target")
-      docker_compat.wait_for_unit("sockets.target")
-      start_all()
-
-      with subtest("Run container as root with crun"):
-          rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          rootful.succeed(
-              "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-          )
-          rootful.succeed("podman ps | grep sleeping")
-          rootful.succeed("podman stop sleeping")
-          rootful.succeed("podman rm sleeping")
-
-      with subtest("Run container as root with the default backend"):
-          rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          rootful.succeed(
-              "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-          )
-          rootful.succeed("podman ps | grep sleeping")
-          rootful.succeed("podman stop sleeping")
-          rootful.succeed("podman rm sleeping")
-
-      with subtest("runc is not available by default"):
-          rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          out = rootful.fail(
-              "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10 2>&1"
-          )
-          t.assertIn("no valid executable found for OCI runtime runc", out)
-
-      with subtest("Run container as root with runc"):
-          rootful_runc.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          rootful_runc.succeed(
-              "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-          )
-          rootful_runc.succeed("podman ps | grep sleeping")
-          rootful_runc.succeed("podman stop sleeping")
-          rootful_runc.succeed("podman rm sleeping")
-
-      # start systemd session for rootless
-      rootless.succeed("loginctl enable-linger alice")
-      rootless.succeed(su_cmd("whoami"))
-      rootless.sleep(1)
-
-      with subtest("Run container rootless with crun"):
-          rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
-          rootless.succeed(
-              su_cmd(
-                  "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-              )
-          )
-          rootless.succeed(su_cmd("podman ps | grep sleeping"))
-          rootless.succeed(su_cmd("podman stop sleeping"))
-          rootless.succeed(su_cmd("podman rm sleeping"))
-
-      with subtest("Run container rootless with the default backend"):
-          rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
-          rootless.succeed(
-              su_cmd(
-                  "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-              )
-          )
-          rootless.succeed(su_cmd("podman ps | grep sleeping"))
-          rootless.succeed(su_cmd("podman stop sleeping"))
-          rootless.succeed(su_cmd("podman rm sleeping"))
-
-      with subtest("rootlessport"):
-          rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
-          rootless.succeed(
-              su_cmd(
-                  "podman run -d -p 9000:8888 --name=rootlessport -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8888"
-              )
-          )
-          rootless.succeed(su_cmd("podman ps | grep rootlessport"))
-          rootless.wait_until_succeeds(su_cmd("${pkgs.curl}/bin/curl localhost:9000 | grep Testing"))
-          rootless.succeed(su_cmd("podman stop rootlessport"))
-          rootless.succeed(su_cmd("podman rm rootlessport"))
-
-      with subtest("Run container with init"):
-          rootful.succeed(
-              "tar cv -C ${pkgs.pkgsStatic.busybox} . | podman import - busybox"
-          )
-          pid = rootful.succeed("podman run --rm busybox readlink /proc/self").strip()
-          assert pid == "1"
-          pid = rootful.succeed("podman run --rm --init busybox readlink /proc/self").strip()
-          assert pid == "2"
-
-      with subtest("podman logs can read compressed journal files"):
-          rootful.succeed(
-              "podman run --name=journald --log-driver=journald busybox echo podman-journald-test"
-          )
-          rootful.wait_until_succeeds(
-              "podman logs journald | grep podman-journald-test", timeout=30
-          )
-          rootful.succeed("podman rm journald")
-
-      with subtest("A podman member can use the docker cli"):
-          docker.succeed(su_cmd("docker version"))
-
-      with subtest("Run container via docker cli"):
-          docker.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          docker.succeed(
-            "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin localhost/scratchimg /bin/sleep 10"
-          )
-          docker.succeed("docker ps | grep sleeping")
-          docker.succeed("podman ps | grep sleeping")
-          docker.succeed("docker stop sleeping")
-          docker.succeed("docker rm sleeping")
-
-      with subtest("A podman non-member can not use the docker cli"):
-          docker.fail(su_cmd("docker version", user="mallory"))
-
-      with subtest("A rootless quadlet container service is created"):
-          dir = "/home/alice/.config/containers/systemd"
-          rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
-          rootless.succeed(su_cmd(f"mkdir -p {dir}"))
-          rootless.succeed(su_cmd(f"cp -f ${quadletContainerFile} {dir}/quadlet.container"))
-          rootless.systemctl("daemon-reload", "alice")
-          rootless.systemctl("start network-online.target")
-          rootless.systemctl("start quadlet", "alice")
-          rootless.wait_until_succeeds(su_cmd("podman ps | grep quadlet"), timeout=20)
-          rootless.systemctl("stop quadlet", "alice")
-
-      with subtest("Docker compat works"):
-          docker_compat.succeed("tar cv --files-from /dev/null | docker import - scratchimg")
-          docker_compat.succeed(
-            "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin localhost/scratchimg /bin/sleep 10"
-          )
-          docker_compat.succeed("docker ps | grep sleeping")
-          docker_compat.succeed("podman ps | grep sleeping")
-          docker_compat.succeed("docker stop sleeping")
-          docker_compat.succeed("docker rm sleeping")
-      # TODO: add docker-compose test
-
-    '';
-  }
-)
+      };
+  };
+
+  testScript = ''
+    import shlex
+
+
+    def su_cmd(cmd, user = "alice"):
+        cmd = shlex.quote(cmd)
+        return f"su {user} -l -c {cmd}"
+
+
+    rootful.wait_for_unit("sockets.target")
+    rootful_runc.wait_for_unit("sockets.target")
+    rootless.wait_for_unit("sockets.target")
+    docker.wait_for_unit("sockets.target")
+    docker_compat.wait_for_unit("sockets.target")
+    start_all()
+
+    with subtest("Run container as root with crun"):
+        rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+        rootful.succeed(
+            "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+        )
+        rootful.succeed("podman ps | grep sleeping")
+        rootful.succeed("podman stop sleeping")
+        rootful.succeed("podman rm sleeping")
+
+    with subtest("Run container as root with the default backend"):
+        rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+        rootful.succeed(
+            "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+        )
+        rootful.succeed("podman ps | grep sleeping")
+        rootful.succeed("podman stop sleeping")
+        rootful.succeed("podman rm sleeping")
+
+    with subtest("runc is not available by default"):
+        rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+        out = rootful.fail(
+            "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10 2>&1"
+        )
+        t.assertIn("no valid executable found for OCI runtime runc", out)
+
+    with subtest("Run container as root with runc"):
+        rootful_runc.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+        rootful_runc.succeed(
+            "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+        )
+        rootful_runc.succeed("podman ps | grep sleeping")
+        rootful_runc.succeed("podman stop sleeping")
+        rootful_runc.succeed("podman rm sleeping")
+
+    # start systemd session for rootless
+    rootless.succeed("loginctl enable-linger alice")
+    rootless.succeed(su_cmd("whoami"))
+    rootless.sleep(1)
+
+    with subtest("Run container rootless with crun"):
+        rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
+        rootless.succeed(
+            su_cmd(
+                "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+            )
+        )
+        rootless.succeed(su_cmd("podman ps | grep sleeping"))
+        rootless.succeed(su_cmd("podman stop sleeping"))
+        rootless.succeed(su_cmd("podman rm sleeping"))
+
+    with subtest("Run container rootless with the default backend"):
+        rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
+        rootless.succeed(
+            su_cmd(
+                "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+            )
+        )
+        rootless.succeed(su_cmd("podman ps | grep sleeping"))
+        rootless.succeed(su_cmd("podman stop sleeping"))
+        rootless.succeed(su_cmd("podman rm sleeping"))
+
+    with subtest("rootlessport"):
+        rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
+        rootless.succeed(
+            su_cmd(
+                "podman run -d -p 9000:8888 --name=rootlessport -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin -w ${pkgs.writeTextDir "index.html" "<h1>Testing</h1>"} scratchimg ${pkgs.python3}/bin/python -m http.server 8888"
+            )
+        )
+        rootless.succeed(su_cmd("podman ps | grep rootlessport"))
+        rootless.wait_until_succeeds(su_cmd("${pkgs.curl}/bin/curl localhost:9000 | grep Testing"))
+        rootless.succeed(su_cmd("podman stop rootlessport"))
+        rootless.succeed(su_cmd("podman rm rootlessport"))
+
+    with subtest("Run container with init"):
+        rootful.succeed(
+            "tar cv -C ${pkgs.pkgsStatic.busybox} . | podman import - busybox"
+        )
+        pid = rootful.succeed("podman run --rm busybox readlink /proc/self").strip()
+        assert pid == "1"
+        pid = rootful.succeed("podman run --rm --init busybox readlink /proc/self").strip()
+        assert pid == "2"
+
+    with subtest("podman logs can read compressed journal files"):
+        rootful.succeed(
+            "podman run --name=journald --log-driver=journald busybox echo podman-journald-test"
+        )
+        rootful.wait_until_succeeds(
+            "podman logs journald | grep podman-journald-test", timeout=30
+        )
+        rootful.succeed("podman rm journald")
+
+    with subtest("A podman member can use the docker cli"):
+        docker.succeed(su_cmd("docker version"))
+
+    with subtest("Run container via docker cli"):
+        docker.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+        docker.succeed(
+          "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin localhost/scratchimg /bin/sleep 10"
+        )
+        docker.succeed("docker ps | grep sleeping")
+        docker.succeed("podman ps | grep sleeping")
+        docker.succeed("docker stop sleeping")
+        docker.succeed("docker rm sleeping")
+
+    with subtest("A podman non-member can not use the docker cli"):
+        docker.fail(su_cmd("docker version", user="mallory"))
+
+    with subtest("A rootless quadlet container service is created"):
+        dir = "/home/alice/.config/containers/systemd"
+        rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
+        rootless.succeed(su_cmd(f"mkdir -p {dir}"))
+        rootless.succeed(su_cmd(f"cp -f ${quadletContainerFile} {dir}/quadlet.container"))
+        rootless.systemctl("daemon-reload", "alice")
+        rootless.systemctl("start network-online.target")
+        rootless.systemctl("start quadlet", "alice")
+        rootless.wait_until_succeeds(su_cmd("podman ps | grep quadlet"), timeout=20)
+        rootless.systemctl("stop quadlet", "alice")
+
+    with subtest("Docker compat works"):
+        docker_compat.succeed("tar cv --files-from /dev/null | docker import - scratchimg")
+        docker_compat.succeed(
+          "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin localhost/scratchimg /bin/sleep 10"
+        )
+        docker_compat.succeed("docker ps | grep sleeping")
+        docker_compat.succeed("podman ps | grep sleeping")
+        docker_compat.succeed("docker stop sleeping")
+        docker_compat.succeed("docker rm sleeping")
+    # TODO: add docker-compose test
+
+  '';
+}
diff --git a/nixos/tests/podman/tls-ghostunnel.nix b/nixos/tests/podman/tls-ghostunnel.nix
index 027683df4b25..66261fa5fc22 100644
--- a/nixos/tests/podman/tls-ghostunnel.nix
+++ b/nixos/tests/podman/tls-ghostunnel.nix
@@ -1,149 +1,147 @@
 # This test runs podman as a backend for the Docker CLI.
-import ../make-test-python.nix (
-  { pkgs, lib, ... }:
-
-  let
-    gen-ca = pkgs.writeScript "gen-ca" ''
-      # Create CA
-      PATH="${pkgs.openssl}/bin:$PATH"
-      openssl genrsa -out ca-key.pem 4096
-      openssl req -new -x509 -days 365 -key ca-key.pem -sha256 -subj '/C=NL/ST=Zuid-Holland/L=The Hague/O=Stevige Balken en Planken B.V./OU=OpSec/CN=Certificate Authority' -out ca.pem
-
-      # Create service
-      openssl genrsa -out podman-key.pem 4096
-      openssl req -subj '/CN=podman' -sha256 -new -key podman-key.pem -out service.csr
-      echo subjectAltName = DNS:podman,IP:127.0.0.1 >> extfile.cnf
-      echo extendedKeyUsage = serverAuth >> extfile.cnf
-      openssl x509 -req -days 365 -sha256 -in service.csr -CA ca.pem -CAkey ca-key.pem -CAcreateserial -out podman-cert.pem -extfile extfile.cnf
-
-      # Create client
-      openssl genrsa -out client-key.pem 4096
-      openssl req -subj '/CN=client' -new -key client-key.pem -out client.csr
-      echo extendedKeyUsage = clientAuth > extfile-client.cnf
-      openssl x509 -req -days 365 -sha256 -in client.csr -CA ca.pem -CAkey ca-key.pem -CAcreateserial -out client-cert.pem -extfile extfile-client.cnf
-
-      # Create CA 2
-      PATH="${pkgs.openssl}/bin:$PATH"
-      openssl genrsa -out ca-2-key.pem 4096
-      openssl req -new -x509 -days 365 -key ca-2-key.pem -sha256 -subj '/C=NL/ST=Zuid-Holland/L=The Hague/O=Stevige Balken en Planken B.V./OU=OpSec/CN=Certificate Authority' -out ca-2.pem
-
-      # Create client signed by CA 2
-      openssl genrsa -out client-2-key.pem 4096
-      openssl req -subj '/CN=client' -new -key client-2-key.pem -out client-2.csr
-      echo extendedKeyUsage = clientAuth > extfile-client.cnf
-      openssl x509 -req -days 365 -sha256 -in client-2.csr -CA ca-2.pem -CAkey ca-2-key.pem -CAcreateserial -out client-2-cert.pem -extfile extfile-client.cnf
-
-    '';
-  in
-  {
-    name = "podman-tls-ghostunnel";
-    meta = {
-      maintainers = lib.teams.podman.members ++ [ lib.maintainers.roberth ];
-    };
-
-    nodes = {
-      podman =
-        { pkgs, ... }:
-        {
-          virtualisation.podman.enable = true;
-          virtualisation.podman.dockerSocket.enable = true;
-          virtualisation.podman.networkSocket = {
-            enable = true;
-            openFirewall = true;
-            server = "ghostunnel";
-            tls.cert = "/root/podman-cert.pem";
-            tls.key = "/root/podman-key.pem";
-            tls.cacert = "/root/ca.pem";
-          };
-
-          environment.systemPackages = [
-            pkgs.docker-client
-          ];
-
-          users.users.alice = {
-            isNormalUser = true;
-            home = "/home/alice";
-            description = "Alice Foobar";
-            extraGroups = [ "podman" ];
-          };
-
-        };
-
-      client =
-        { ... }:
-        {
-          environment.systemPackages = [
-            # Installs the docker _client_ only
-            # Normally, you'd want `virtualisation.docker.enable = true;`.
-            pkgs.docker-client
-          ];
-          environment.variables.DOCKER_HOST = "podman:2376";
-          environment.variables.DOCKER_TLS_VERIFY = "1";
+{ pkgs, lib, ... }:
+
+let
+  gen-ca = pkgs.writeScript "gen-ca" ''
+    # Create CA
+    PATH="${pkgs.openssl}/bin:$PATH"
+    openssl genrsa -out ca-key.pem 4096
+    openssl req -new -x509 -days 365 -key ca-key.pem -sha256 -subj '/C=NL/ST=Zuid-Holland/L=The Hague/O=Stevige Balken en Planken B.V./OU=OpSec/CN=Certificate Authority' -out ca.pem
+
+    # Create service
+    openssl genrsa -out podman-key.pem 4096
+    openssl req -subj '/CN=podman' -sha256 -new -key podman-key.pem -out service.csr
+    echo subjectAltName = DNS:podman,IP:127.0.0.1 >> extfile.cnf
+    echo extendedKeyUsage = serverAuth >> extfile.cnf
+    openssl x509 -req -days 365 -sha256 -in service.csr -CA ca.pem -CAkey ca-key.pem -CAcreateserial -out podman-cert.pem -extfile extfile.cnf
+
+    # Create client
+    openssl genrsa -out client-key.pem 4096
+    openssl req -subj '/CN=client' -new -key client-key.pem -out client.csr
+    echo extendedKeyUsage = clientAuth > extfile-client.cnf
+    openssl x509 -req -days 365 -sha256 -in client.csr -CA ca.pem -CAkey ca-key.pem -CAcreateserial -out client-cert.pem -extfile extfile-client.cnf
+
+    # Create CA 2
+    PATH="${pkgs.openssl}/bin:$PATH"
+    openssl genrsa -out ca-2-key.pem 4096
+    openssl req -new -x509 -days 365 -key ca-2-key.pem -sha256 -subj '/C=NL/ST=Zuid-Holland/L=The Hague/O=Stevige Balken en Planken B.V./OU=OpSec/CN=Certificate Authority' -out ca-2.pem
+
+    # Create client signed by CA 2
+    openssl genrsa -out client-2-key.pem 4096
+    openssl req -subj '/CN=client' -new -key client-2-key.pem -out client-2.csr
+    echo extendedKeyUsage = clientAuth > extfile-client.cnf
+    openssl x509 -req -days 365 -sha256 -in client-2.csr -CA ca-2.pem -CAkey ca-2-key.pem -CAcreateserial -out client-2-cert.pem -extfile extfile-client.cnf
+
+  '';
+in
+{
+  name = "podman-tls-ghostunnel";
+  meta = {
+    maintainers = lib.teams.podman.members ++ [ lib.maintainers.roberth ];
+  };
+
+  nodes = {
+    podman =
+      { pkgs, ... }:
+      {
+        virtualisation.podman.enable = true;
+        virtualisation.podman.dockerSocket.enable = true;
+        virtualisation.podman.networkSocket = {
+          enable = true;
+          openFirewall = true;
+          server = "ghostunnel";
+          tls.cert = "/root/podman-cert.pem";
+          tls.key = "/root/podman-key.pem";
+          tls.cacert = "/root/ca.pem";
         };
-    };
-
-    testScript = ''
-      import subprocess
-      import shlex
-
-
-      def su_cmd(user, cmd):
-          cmd = shlex.quote(cmd)
-          return f"su {user} -l -c {cmd}"
-
-      def cmd(command):
-        print(f"+{command}")
-        r = subprocess.run(command, shell=True).returncode
-        if r != 0:
-          raise Exception(f"Command {command} failed with exit code {r}")
-
-      start_all()
-      cmd("${gen-ca}")
-
-      podman.copy_from_host("ca.pem", "/root/ca.pem")
-      podman.copy_from_host("podman-cert.pem", "/root/podman-cert.pem")
-      podman.copy_from_host("podman-key.pem", "/root/podman-key.pem")
 
-      client.copy_from_host("ca.pem", "/root/.docker/ca.pem")
-      # client.copy_from_host("podman-cert.pem", "/root/podman-cert.pem")
-      client.copy_from_host("client-cert.pem", "/root/.docker/cert.pem")
-      client.copy_from_host("client-key.pem", "/root/.docker/key.pem")
+        environment.systemPackages = [
+          pkgs.docker-client
+        ];
 
-      # TODO (ghostunnel): add file watchers so the restart isn't necessary
-      podman.succeed("systemctl reset-failed && systemctl restart ghostunnel-server-podman-socket.service")
-
-      podman.wait_for_unit("sockets.target")
-      podman.wait_for_unit("ghostunnel-server-podman-socket.service")
-
-      with subtest("Root docker cli also works"):
-          podman.succeed("docker version")
-
-      with subtest("A podman member can also still use the docker cli"):
-          podman.succeed(su_cmd("alice", "docker version"))
-
-      with subtest("Run container remotely via docker cli"):
-          client.succeed("docker version")
-
-          # via socket would be nicer
-          podman.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-
-          client.succeed(
-            "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin localhost/scratchimg /bin/sleep 10"
-          )
-          client.succeed("docker ps | grep sleeping")
-          podman.succeed("docker ps | grep sleeping")
-          client.succeed("docker stop sleeping")
-          client.succeed("docker rm sleeping")
-
-      with subtest("Clients without cert will be denied"):
-          client.succeed("rm /root/.docker/{cert,key}.pem")
-          client.fail("docker version")
-
-      with subtest("Clients with wrong cert will be denied"):
-          client.copy_from_host("client-2-cert.pem", "/root/.docker/cert.pem")
-          client.copy_from_host("client-2-key.pem", "/root/.docker/key.pem")
-          client.fail("docker version")
+        users.users.alice = {
+          isNormalUser = true;
+          home = "/home/alice";
+          description = "Alice Foobar";
+          extraGroups = [ "podman" ];
+        };
 
-    '';
-  }
-)
+      };
+
+    client =
+      { ... }:
+      {
+        environment.systemPackages = [
+          # Installs the docker _client_ only
+          # Normally, you'd want `virtualisation.docker.enable = true;`.
+          pkgs.docker-client
+        ];
+        environment.variables.DOCKER_HOST = "podman:2376";
+        environment.variables.DOCKER_TLS_VERIFY = "1";
+      };
+  };
+
+  testScript = ''
+    import subprocess
+    import shlex
+
+
+    def su_cmd(user, cmd):
+        cmd = shlex.quote(cmd)
+        return f"su {user} -l -c {cmd}"
+
+    def cmd(command):
+      print(f"+{command}")
+      r = subprocess.run(command, shell=True).returncode
+      if r != 0:
+        raise Exception(f"Command {command} failed with exit code {r}")
+
+    start_all()
+    cmd("${gen-ca}")
+
+    podman.copy_from_host("ca.pem", "/root/ca.pem")
+    podman.copy_from_host("podman-cert.pem", "/root/podman-cert.pem")
+    podman.copy_from_host("podman-key.pem", "/root/podman-key.pem")
+
+    client.copy_from_host("ca.pem", "/root/.docker/ca.pem")
+    # client.copy_from_host("podman-cert.pem", "/root/podman-cert.pem")
+    client.copy_from_host("client-cert.pem", "/root/.docker/cert.pem")
+    client.copy_from_host("client-key.pem", "/root/.docker/key.pem")
+
+    # TODO (ghostunnel): add file watchers so the restart isn't necessary
+    podman.succeed("systemctl reset-failed && systemctl restart ghostunnel-server-podman-socket.service")
+
+    podman.wait_for_unit("sockets.target")
+    podman.wait_for_unit("ghostunnel-server-podman-socket.service")
+
+    with subtest("Root docker cli also works"):
+        podman.succeed("docker version")
+
+    with subtest("A podman member can also still use the docker cli"):
+        podman.succeed(su_cmd("alice", "docker version"))
+
+    with subtest("Run container remotely via docker cli"):
+        client.succeed("docker version")
+
+        # via socket would be nicer
+        podman.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+
+        client.succeed(
+          "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin localhost/scratchimg /bin/sleep 10"
+        )
+        client.succeed("docker ps | grep sleeping")
+        podman.succeed("docker ps | grep sleeping")
+        client.succeed("docker stop sleeping")
+        client.succeed("docker rm sleeping")
+
+    with subtest("Clients without cert will be denied"):
+        client.succeed("rm /root/.docker/{cert,key}.pem")
+        client.fail("docker version")
+
+    with subtest("Clients with wrong cert will be denied"):
+        client.copy_from_host("client-2-cert.pem", "/root/.docker/cert.pem")
+        client.copy_from_host("client-2-key.pem", "/root/.docker/key.pem")
+        client.fail("docker version")
+
+  '';
+}
