From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] etcd: refactor tests for all versions
Date: Sun, 19 Oct 2025 13:25:27 +0000
Message-ID: <453537.patch.7f01181696ba@nixpkgs.nixlore.dev>
In-Reply-To: <453537@nixpkgs.nixlore.dev>
References: <453537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453537/commits/7f01181696ba872631a983871232a2b2a878bd21
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |   3 +-
 nixos/tests/etcd/default.nix         |  43 +++++++
 nixos/tests/etcd/etcd-cluster.nix    | 173 ---------------------------
 nixos/tests/etcd/etcd.nix            |  22 ----
 nixos/tests/etcd/multi-node.nix      | 173 +++++++++++++++++++++++++++
 nixos/tests/etcd/single-node.nix     |  25 ++++
 pkgs/by-name/et/etcd_3_4/package.nix |   3 +
 pkgs/by-name/et/etcd_3_5/package.nix |   6 +-
 pkgs/by-name/et/etcd_3_6/package.nix |   6 +-
 9 files changed, 247 insertions(+), 207 deletions(-)
 create mode 100644 nixos/tests/etcd/default.nix
 delete mode 100644 nixos/tests/etcd/etcd-cluster.nix
 delete mode 100644 nixos/tests/etcd/etcd.nix
 create mode 100644 nixos/tests/etcd/multi-node.nix
 create mode 100644 nixos/tests/etcd/single-node.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7ef0a3a4a368..a78605d74ac3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -515,8 +515,7 @@ in
   ergochat = runTest ./ergochat.nix;
   esphome = runTest ./esphome.nix;
   etc = pkgs.callPackage ../modules/system/etc/test.nix { inherit evalMinimalConfig; };
-  etcd = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./etcd/etcd.nix;
-  etcd-cluster = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./etcd/etcd-cluster.nix;
+  etcd = import ./etcd/default.nix { inherit pkgs runTest; };
   etebase-server = runTest ./etebase-server.nix;
   etesync-dav = runTest ./etesync-dav.nix;
   evcc = runTest ./evcc.nix;
diff --git a/nixos/tests/etcd/default.nix b/nixos/tests/etcd/default.nix
new file mode 100644
index 000000000000..96add9670a95
--- /dev/null
+++ b/nixos/tests/etcd/default.nix
@@ -0,0 +1,43 @@
+{
+  pkgs,
+  runTest,
+  ...
+}:
+
+let
+  testEtcd =
+    path: oPkgs:
+    runTest (
+      let
+        etcdPkgs = pkgs // oPkgs;
+      in
+      pkgs.lib.recursiveUpdate {
+        meta = {
+          maintainers = etcdPkgs.etcd.meta.maintainers;
+          platforms = [
+            "aarch64-linux"
+            "x86_64-linux"
+          ];
+        };
+      } (import path etcdPkgs)
+    );
+  testEtcdPkg = pkg: path: testEtcd path { etcd = pkg; };
+  testEtcd_3_4 = testEtcdPkg pkgs.etcd_3_4;
+  testEtcd_3_5 = testEtcdPkg pkgs.etcd_3_5;
+  testEtcd_3_6 = testEtcdPkg pkgs.etcd_3_6;
+in
+
+{
+  "3_4" = {
+    multi-node = testEtcd_3_4 ./multi-node.nix;
+    single-node = testEtcd_3_4 ./single-node.nix;
+  };
+  "3_5" = {
+    multi-node = testEtcd_3_5 ./multi-node.nix;
+    single-node = testEtcd_3_5 ./single-node.nix;
+  };
+  "3_6" = {
+    multi-node = testEtcd_3_6 ./multi-node.nix;
+    single-node = testEtcd_3_6 ./single-node.nix;
+  };
+}
diff --git a/nixos/tests/etcd/etcd-cluster.nix b/nixos/tests/etcd/etcd-cluster.nix
deleted file mode 100644
index aa66c8498356..000000000000
--- a/nixos/tests/etcd/etcd-cluster.nix
+++ /dev/null
@@ -1,173 +0,0 @@
-# This test runs simple etcd cluster
-
-{ lib, pkgs, ... }:
-let
-  runWithOpenSSL =
-    file: cmd:
-    pkgs.runCommand file {
-      buildInputs = [ pkgs.openssl ];
-    } cmd;
-
-  ca_key = runWithOpenSSL "ca-key.pem" "openssl genrsa -out $out 2048";
-  ca_pem = runWithOpenSSL "ca.pem" ''
-    openssl req \
-      -x509 -new -nodes -key ${ca_key} \
-      -days 10000 -out $out -subj "/CN=etcd-ca"
-  '';
-  etcd_key = runWithOpenSSL "etcd-key.pem" "openssl genrsa -out $out 2048";
-  etcd_csr = runWithOpenSSL "etcd.csr" ''
-    openssl req \
-       -new -key ${etcd_key} \
-       -out $out -subj "/CN=etcd" \
-       -config ${openssl_cnf}
-  '';
-  etcd_cert = runWithOpenSSL "etcd.pem" ''
-    openssl x509 \
-      -req -in ${etcd_csr} \
-      -CA ${ca_pem} -CAkey ${ca_key} \
-      -CAcreateserial -out $out \
-      -days 365 -extensions v3_req \
-      -extfile ${openssl_cnf}
-  '';
-
-  etcd_client_key = runWithOpenSSL "etcd-client-key.pem" "openssl genrsa -out $out 2048";
-
-  etcd_client_csr = runWithOpenSSL "etcd-client-key.pem" ''
-    openssl req \
-      -new -key ${etcd_client_key} \
-      -out $out -subj "/CN=etcd-client" \
-      -config ${client_openssl_cnf}
-  '';
-
-  etcd_client_cert = runWithOpenSSL "etcd-client.crt" ''
-    openssl x509 \
-      -req -in ${etcd_client_csr} \
-      -CA ${ca_pem} -CAkey ${ca_key} -CAcreateserial \
-      -out $out -days 365 -extensions v3_req \
-      -extfile ${client_openssl_cnf}
-  '';
-
-  openssl_cnf = pkgs.writeText "openssl.cnf" ''
-    ions = v3_req
-    distinguished_name = req_distinguished_name
-    [req_distinguished_name]
-    [ v3_req ]
-    basicConstraints = CA:FALSE
-    keyUsage = digitalSignature, keyEncipherment
-    extendedKeyUsage = serverAuth, clientAuth
-    subjectAltName = @alt_names
-    [alt_names]
-    DNS.1 = node1
-    DNS.2 = node2
-    DNS.3 = node3
-    IP.1 = 127.0.0.1
-  '';
-
-  client_openssl_cnf = pkgs.writeText "client-openssl.cnf" ''
-    ions = v3_req
-    distinguished_name = req_distinguished_name
-    [req_distinguished_name]
-    [ v3_req ]
-    basicConstraints = CA:FALSE
-    keyUsage = digitalSignature, keyEncipherment
-    extendedKeyUsage = clientAuth
-  '';
-
-  nodeConfig = {
-    services = {
-      etcd = {
-        enable = true;
-        keyFile = etcd_key;
-        certFile = etcd_cert;
-        trustedCaFile = ca_pem;
-        clientCertAuth = true;
-        listenClientUrls = [ "https://127.0.0.1:2379" ];
-        listenPeerUrls = [ "https://0.0.0.0:2380" ];
-      };
-    };
-
-    environment.variables = {
-      ETCD_CERT_FILE = "${etcd_client_cert}";
-      ETCD_KEY_FILE = "${etcd_client_key}";
-      ETCD_CA_FILE = "${ca_pem}";
-      ETCDCTL_ENDPOINTS = "https://127.0.0.1:2379";
-      ETCDCTL_CACERT = "${ca_pem}";
-      ETCDCTL_CERT = "${etcd_cert}";
-      ETCDCTL_KEY = "${etcd_key}";
-    };
-
-    networking.firewall.allowedTCPPorts = [ 2380 ];
-  };
-in
-{
-  name = "etcd-cluster";
-
-  meta.maintainers = with lib.maintainers; [ offline ];
-
-  nodes = {
-    node1 =
-      { ... }:
-      {
-        require = [ nodeConfig ];
-        services.etcd = {
-          initialCluster = [
-            "node1=https://node1:2380"
-            "node2=https://node2:2380"
-          ];
-          initialAdvertisePeerUrls = [ "https://node1:2380" ];
-        };
-      };
-
-    node2 =
-      { ... }:
-      {
-        require = [ nodeConfig ];
-        services.etcd = {
-          initialCluster = [
-            "node1=https://node1:2380"
-            "node2=https://node2:2380"
-          ];
-          initialAdvertisePeerUrls = [ "https://node2:2380" ];
-        };
-      };
-
-    node3 =
-      { ... }:
-      {
-        require = [ nodeConfig ];
-        services.etcd = {
-          initialCluster = [
-            "node1=https://node1:2380"
-            "node2=https://node2:2380"
-            "node3=https://node3:2380"
-          ];
-          initialAdvertisePeerUrls = [ "https://node3:2380" ];
-          initialClusterState = "existing";
-        };
-      };
-  };
-
-  testScript = ''
-    with subtest("should start etcd cluster"):
-        node1.start()
-        node2.start()
-        node1.wait_for_unit("etcd.service")
-        node2.wait_for_unit("etcd.service")
-        node2.wait_until_succeeds("etcdctl endpoint status")
-        node1.succeed("etcdctl put /foo/bar 'Hello world'")
-        node2.succeed("etcdctl get /foo/bar | grep 'Hello world'")
-
-    with subtest("should add another member"):
-        node1.wait_until_succeeds("etcdctl member add node3 --peer-urls=https://node3:2380")
-        node3.start()
-        node3.wait_for_unit("etcd.service")
-        node3.wait_until_succeeds("etcdctl member list | grep 'node3'")
-        node3.succeed("etcdctl endpoint status")
-
-    with subtest("should survive member crash"):
-        node3.crash()
-        node1.succeed("etcdctl endpoint status")
-        node1.succeed("etcdctl put /foo/bar 'Hello degraded world'")
-        node1.succeed("etcdctl get /foo/bar | grep 'Hello degraded world'")
-  '';
-}
diff --git a/nixos/tests/etcd/etcd.nix b/nixos/tests/etcd/etcd.nix
deleted file mode 100644
index 9c423ef35185..000000000000
--- a/nixos/tests/etcd/etcd.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-# This test runs simple etcd node
-{ lib, ... }:
-{
-  name = "etcd";
-  meta.maintainers = with lib.maintainers; [ offline ];
-
-  nodes.node = {
-    services.etcd.enable = true;
-  };
-
-  testScript = ''
-    with subtest("should start etcd node"):
-        node.start()
-        node.wait_for_unit("etcd.service")
-        # Add additional wait for actual readiness
-        node.wait_until_succeeds("etcdctl endpoint health")
-
-    with subtest("should write and read some values to etcd"):
-        node.succeed("etcdctl put /foo/bar 'Hello world'")
-        node.succeed("etcdctl get /foo/bar | grep 'Hello world'")
-  '';
-}
diff --git a/nixos/tests/etcd/multi-node.nix b/nixos/tests/etcd/multi-node.nix
new file mode 100644
index 000000000000..0ce36d0f14b6
--- /dev/null
+++ b/nixos/tests/etcd/multi-node.nix
@@ -0,0 +1,173 @@
+{ pkgs, etcd, ... }:
+
+let
+  runWithOpenSSL =
+    file: cmd:
+    pkgs.runCommand file {
+      buildInputs = [ pkgs.openssl ];
+    } cmd;
+
+  ca_key = runWithOpenSSL "ca-key.pem" "openssl genrsa -out $out 2048";
+  ca_pem = runWithOpenSSL "ca.pem" ''
+    openssl req \
+      -x509 -new -nodes -key ${ca_key} \
+      -days 10000 -out $out -subj "/CN=etcd-ca"
+  '';
+  etcd_key = runWithOpenSSL "etcd-key.pem" "openssl genrsa -out $out 2048";
+  etcd_csr = runWithOpenSSL "etcd.csr" ''
+    openssl req \
+       -new -key ${etcd_key} \
+       -out $out -subj "/CN=etcd" \
+       -config ${openssl_cnf}
+  '';
+  etcd_cert = runWithOpenSSL "etcd.pem" ''
+    openssl x509 \
+      -req -in ${etcd_csr} \
+      -CA ${ca_pem} -CAkey ${ca_key} \
+      -CAcreateserial -out $out \
+      -days 365 -extensions v3_req \
+      -extfile ${openssl_cnf}
+  '';
+
+  etcd_client_key = runWithOpenSSL "etcd-client-key.pem" "openssl genrsa -out $out 2048";
+
+  etcd_client_csr = runWithOpenSSL "etcd-client-key.pem" ''
+    openssl req \
+      -new -key ${etcd_client_key} \
+      -out $out -subj "/CN=etcd-client" \
+      -config ${client_openssl_cnf}
+  '';
+
+  etcd_client_cert = runWithOpenSSL "etcd-client.crt" ''
+    openssl x509 \
+      -req -in ${etcd_client_csr} \
+      -CA ${ca_pem} -CAkey ${ca_key} -CAcreateserial \
+      -out $out -days 365 -extensions v3_req \
+      -extfile ${client_openssl_cnf}
+  '';
+
+  openssl_cnf = pkgs.writeText "openssl.cnf" ''
+    ions = v3_req
+    distinguished_name = req_distinguished_name
+    [req_distinguished_name]
+    [ v3_req ]
+    basicConstraints = CA:FALSE
+    keyUsage = digitalSignature, keyEncipherment
+    extendedKeyUsage = serverAuth, clientAuth
+    subjectAltName = @alt_names
+    [alt_names]
+    DNS.1 = node1
+    DNS.2 = node2
+    DNS.3 = node3
+    IP.1 = 127.0.0.1
+  '';
+
+  client_openssl_cnf = pkgs.writeText "client-openssl.cnf" ''
+    ions = v3_req
+    distinguished_name = req_distinguished_name
+    [req_distinguished_name]
+    [ v3_req ]
+    basicConstraints = CA:FALSE
+    keyUsage = digitalSignature, keyEncipherment
+    extendedKeyUsage = clientAuth
+  '';
+
+  nodeConfig = {
+    services = {
+      etcd = {
+        enable = true;
+        package = etcd;
+        keyFile = etcd_key;
+        certFile = etcd_cert;
+        trustedCaFile = ca_pem;
+        clientCertAuth = true;
+        listenClientUrls = [ "https://127.0.0.1:2379" ];
+        listenPeerUrls = [ "https://0.0.0.0:2380" ];
+      };
+    };
+
+    environment.variables = {
+      ETCD_CERT_FILE = "${etcd_client_cert}";
+      ETCD_KEY_FILE = "${etcd_client_key}";
+      ETCD_CA_FILE = "${ca_pem}";
+      ETCDCTL_ENDPOINTS = "https://127.0.0.1:2379";
+      ETCDCTL_CACERT = "${ca_pem}";
+      ETCDCTL_CERT = "${etcd_cert}";
+      ETCDCTL_KEY = "${etcd_key}";
+    };
+
+    networking.firewall.allowedTCPPorts = [ 2380 ];
+  };
+in
+
+{
+  name = "etcd-multi-node";
+
+  nodes = {
+    node1 =
+      { ... }:
+      {
+        require = [ nodeConfig ];
+        services.etcd = {
+          initialCluster = [
+            "node1=https://node1:2380"
+            "node2=https://node2:2380"
+          ];
+          initialAdvertisePeerUrls = [ "https://node1:2380" ];
+        };
+      };
+
+    node2 =
+      { ... }:
+      {
+        require = [ nodeConfig ];
+        services.etcd = {
+          initialCluster = [
+            "node1=https://node1:2380"
+            "node2=https://node2:2380"
+          ];
+          initialAdvertisePeerUrls = [ "https://node2:2380" ];
+        };
+      };
+
+    node3 =
+      { ... }:
+      {
+        require = [ nodeConfig ];
+        services.etcd = {
+          initialCluster = [
+            "node1=https://node1:2380"
+            "node2=https://node2:2380"
+            "node3=https://node3:2380"
+          ];
+          initialAdvertisePeerUrls = [ "https://node3:2380" ];
+          initialClusterState = "existing";
+        };
+      };
+  };
+
+  testScript = ''
+    with subtest("should start etcd cluster"):
+        node1.start()
+        node2.start()
+        node1.wait_for_unit("etcd.service")
+        node2.wait_for_unit("etcd.service")
+        node2.wait_until_succeeds("etcdctl endpoint status")
+        node1.succeed("etcdctl put /foo/bar 'Hello world'")
+        node2.succeed("etcdctl get /foo/bar | grep 'Hello world'")
+
+    with subtest("should add another member"):
+        node1.wait_until_succeeds("etcdctl member add node3 --peer-urls=https://node3:2380")
+        node3.start()
+        node3.wait_for_unit("etcd.service")
+        node3.wait_until_succeeds("etcdctl member list | grep 'node3'")
+        node3.succeed("etcdctl endpoint status")
+
+    with subtest("should survive member crash"):
+        node3.crash()
+        node1.succeed("etcdctl endpoint status")
+        node1.succeed("etcdctl put /foo/bar 'Hello degraded world'")
+        node1.succeed("etcdctl get /foo/bar | grep 'Hello degraded world'")
+  '';
+
+}
diff --git a/nixos/tests/etcd/single-node.nix b/nixos/tests/etcd/single-node.nix
new file mode 100644
index 000000000000..0d2bdea166d9
--- /dev/null
+++ b/nixos/tests/etcd/single-node.nix
@@ -0,0 +1,25 @@
+{ etcd, ... }:
+
+{
+  name = "etcd-single-node";
+
+  nodes.node = {
+    services.etcd = {
+      enable = true;
+      package = etcd;
+    };
+  };
+
+  testScript = ''
+    with subtest("should start etcd node"):
+        node.start()
+        node.wait_for_unit("etcd.service")
+        # Add additional wait for actual readiness
+        node.wait_until_succeeds("etcdctl endpoint health")
+
+    with subtest("should write and read some values to etcd"):
+        node.succeed("etcdctl put /foo/bar 'Hello world'")
+        node.succeed("etcdctl get /foo/bar | grep 'Hello world'")
+  '';
+
+}
diff --git a/pkgs/by-name/et/etcd_3_4/package.nix b/pkgs/by-name/et/etcd_3_4/package.nix
index 19e6a6c62411..50397a79c6f3 100644
--- a/pkgs/by-name/et/etcd_3_4/package.nix
+++ b/pkgs/by-name/et/etcd_3_4/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nixosTests,
 }:
 
 buildGoModule rec {
@@ -36,6 +37,8 @@ buildGoModule rec {
     install -Dm755 bin/* bin/functional/cmd/* -t $out/bin
   '';
 
+  passthru.tests = nixosTests.etcd."3_4";
+
   meta = {
     description = "Distributed reliable key-value store for the most critical data of a distributed system";
     downloadPage = "https://github.com/etcd-io/etcd/";
diff --git a/pkgs/by-name/et/etcd_3_5/package.nix b/pkgs/by-name/et/etcd_3_5/package.nix
index c7a96d2af453..120c9aa6426d 100644
--- a/pkgs/by-name/et/etcd_3_5/package.nix
+++ b/pkgs/by-name/et/etcd_3_5/package.nix
@@ -111,11 +111,7 @@ symlinkJoin {
     deps = {
       inherit etcdserver etcdutl etcdctl;
     };
-
-    tests = {
-      inherit (nixosTests) etcd etcd-cluster;
-      k3s = k3s.passthru.tests.etcd;
-    };
+    tests = nixosTests.etcd."3_5";
     updateScript = ./update.sh;
   };
 
diff --git a/pkgs/by-name/et/etcd_3_6/package.nix b/pkgs/by-name/et/etcd_3_6/package.nix
index c7f75ac9d091..f4bfc90780bc 100644
--- a/pkgs/by-name/et/etcd_3_6/package.nix
+++ b/pkgs/by-name/et/etcd_3_6/package.nix
@@ -132,11 +132,7 @@ symlinkJoin {
     deps = {
       inherit etcdserver etcdutl etcdctl;
     };
-    # Fix-Me: Tests for etcd 3.6 needs work.
-    # tests = {
-    #   inherit (nixosTests) etcd etcd-cluster;
-    #   k3s = k3s.passthru.tests.etcd;
-    # };
+    tests = nixosTests.etcd."3_6";
     updateScript = ./update.sh;
   };
 
