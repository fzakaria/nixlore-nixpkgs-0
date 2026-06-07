From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tests/gunicorn: add test
Date: Sun, 07 Jun 2026 13:16:17 +0000
Message-ID: <529128.patch.2ac8803a747e@nixpkgs.nixlore.dev>
In-Reply-To: <529128@nixpkgs.nixlore.dev>
References: <529128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529128/commits/2ac8803a747e75a1fd635acb5480bf201ac5d67e
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/gunicorn.nix                      | 86 +++++++++++++++++++
 .../python-modules/gunicorn/default.nix       |  5 ++
 3 files changed, 92 insertions(+)
 create mode 100644 nixos/tests/gunicorn.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9d01b75516f7..2c8f4b403205 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -697,6 +697,7 @@ in
   grub = runTest ./grub.nix;
   guacamole-server = runTest ./guacamole-server.nix;
   guix = handleTest ./guix { };
+  gunicorn = runTest ./gunicorn.nix;
   gvisor = runTest ./gvisor.nix;
   h2o = import ./web-servers/h2o {
     inherit runTest;
diff --git a/nixos/tests/gunicorn.nix b/nixos/tests/gunicorn.nix
new file mode 100644
index 000000000000..800cda9ce426
--- /dev/null
+++ b/nixos/tests/gunicorn.nix
@@ -0,0 +1,86 @@
+{ lib, pkgs, ... }:
+
+let
+  writeSimplePythonApp =
+    pname: text:
+    pkgs.python3.pkgs.buildPythonApplication {
+      inherit pname;
+      version = "0.0";
+      pyproject = false;
+      src = pkgs.writeText "${pname}.py" text;
+      unpackPhase = "true";
+      installPhase = ''
+        OUTDIR=$out/${pkgs.python3.sitePackages}
+        mkdir -p $OUTDIR
+        cp $src $OUTDIR/${pname}.py
+      '';
+    };
+
+  dummyApp = {
+    python = pkgs.python3;
+    module = "dummy-wsgi:app";
+    package =
+      writeSimplePythonApp "dummy-wsgi" # python
+        ''
+          def app(environ, start_response):
+              data = b'Up and running!\n'
+              status = '200 OK'
+              response_headers = [
+                  ('Content-type', 'text/plain'),
+                  ('Content-Length', str(len(data)))
+              ]
+              start_response(status, response_headers)
+              return iter([data])
+        '';
+  };
+
+in
+{
+  name = "gunicorn";
+
+  meta = {
+    maintainers = with lib.maintainers; [ euxane ];
+  };
+
+  nodes.machine =
+    { config, ... }:
+    {
+      services.gunicorn.instances."standalone" = {
+        app = dummyApp;
+        socket = {
+          type = "tcp";
+          address = "127.0.0.1:8080";
+        };
+      };
+
+      services.gunicorn.instances."unix-socket" = {
+        app = dummyApp;
+        socket = {
+          inherit (config.services.nginx) user group;
+        };
+      };
+
+      services.nginx = {
+        enable = true;
+        recommendedProxySettings = true;
+        virtualHosts."localhost".locations."/" = {
+          proxyPass = "http://unix:${config.services.gunicorn.instances."unix-socket".socket.address}";
+        };
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    machine.wait_for_unit("gunicorn-standalone.service")
+    machine.wait_for_open_port(8080)
+    machine.succeed("curl -sSf localhost:8080 | grep -q 'Up and running!'")
+
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_open_port(80)
+    machine.succeed("curl -sSf localhost | grep -q 'Up and running!'")
+
+    machine.shutdown()
+  '';
+}
diff --git a/pkgs/development/python-modules/gunicorn/default.nix b/pkgs/development/python-modules/gunicorn/default.nix
index 13c403a59884..944d0ef30a08 100644
--- a/pkgs/development/python-modules/gunicorn/default.nix
+++ b/pkgs/development/python-modules/gunicorn/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  nixosTests,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -51,6 +52,10 @@ buildPythonPackage rec {
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
+  passthru = {
+    tests.simple = nixosTests.gunicorn;
+  };
+
   meta = {
     description = "WSGI HTTP Server for UNIX, fast clients and sleepy applications";
     homepage = "https://github.com/benoitc/gunicorn";
