From: "azey" <me@azey.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/k3s: generalize to rancher
Date: Sun, 21 Dec 2025 17:05:08 +0000
Message-ID: <473019.patch.ffbdc73706b0@nixpkgs.nixlore.dev>
In-Reply-To: <473019@nixpkgs.nixlore.dev>
References: <473019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473019/commits/ffbdc73706b000132c0c6b9bd94cc0a80e58b0b5
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly to 2ce16ee67eae, prepares for merge with nixos/tests/rke2.

(cherry picked from commit 2f5bd8e63ab497c7c2fb6e0e511c67a8dc4f073d)
---
 .github/labeler.yml                           |   2 +-
 nixos/tests/all-tests.nix                     |   2 +-
 nixos/tests/k3s/airgap-images.nix             |  34 ---
 nixos/tests/k3s/auto-deploy-charts.nix        | 204 ----------------
 nixos/tests/k3s/auto-deploy.nix               | 124 ----------
 nixos/tests/k3s/containerd-config.nix         |  59 -----
 nixos/tests/k3s/default.nix                   |  34 ---
 nixos/tests/k3s/etcd.nix                      | 126 ----------
 nixos/tests/k3s/kubelet-config.nix            |  76 ------
 nixos/tests/k3s/multi-node.nix                | 200 ----------------
 nixos/tests/k3s/single-node.nix               | 115 ---------
 nixos/tests/rancher/airgap-images.nix         |  38 +++
 nixos/tests/rancher/auto-deploy-charts.nix    | 218 ++++++++++++++++++
 nixos/tests/rancher/auto-deploy.nix           | 124 ++++++++++
 nixos/tests/rancher/containerd-config.nix     |  55 +++++
 nixos/tests/rancher/default.nix               |  66 ++++++
 nixos/tests/rancher/etcd.nix                  | 125 ++++++++++
 nixos/tests/rancher/kubelet-config.nix        |  72 ++++++
 nixos/tests/rancher/multi-node.nix            | 213 +++++++++++++++++
 nixos/tests/rancher/single-node.nix           | 117 ++++++++++
 .../cluster/k3s/docs/ONBOARDING_MAINTAINER.md |   2 +-
 21 files changed, 1031 insertions(+), 975 deletions(-)
 delete mode 100644 nixos/tests/k3s/airgap-images.nix
 delete mode 100644 nixos/tests/k3s/auto-deploy-charts.nix
 delete mode 100644 nixos/tests/k3s/auto-deploy.nix
 delete mode 100644 nixos/tests/k3s/containerd-config.nix
 delete mode 100644 nixos/tests/k3s/default.nix
 delete mode 100644 nixos/tests/k3s/etcd.nix
 delete mode 100644 nixos/tests/k3s/kubelet-config.nix
 delete mode 100644 nixos/tests/k3s/multi-node.nix
 delete mode 100644 nixos/tests/k3s/single-node.nix
 create mode 100644 nixos/tests/rancher/airgap-images.nix
 create mode 100644 nixos/tests/rancher/auto-deploy-charts.nix
 create mode 100644 nixos/tests/rancher/auto-deploy.nix
 create mode 100644 nixos/tests/rancher/containerd-config.nix
 create mode 100644 nixos/tests/rancher/default.nix
 create mode 100644 nixos/tests/rancher/etcd.nix
 create mode 100644 nixos/tests/rancher/kubelet-config.nix
 create mode 100644 nixos/tests/rancher/multi-node.nix
 create mode 100644 nixos/tests/rancher/single-node.nix

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 0ce739384228..1f534ca4b171 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -263,7 +263,7 @@
           - any-glob-to-any-file:
               - nixos/modules/services/cluster/rancher/default.nix
               - nixos/modules/services/cluster/rancher/k3s.nix
-              - nixos/tests/k3s/**/*
+              - nixos/tests/rancher/**/*
               - pkgs/applications/networking/cluster/k3s/**/*
 
 "6.topic: kernel":
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d347ad6183ad..bf442796490a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -798,7 +798,7 @@ in
   jitsi-meet = runTest ./jitsi-meet.nix;
   jool = import ./jool.nix { inherit pkgs runTest; };
   jotta-cli = runTest ./jotta-cli.nix;
-  k3s = handleTest ./k3s { };
+  k3s = handleTest ./rancher { rancherDistro = "k3s"; };
   kafka = handleTest ./kafka { };
   kanboard = runTest ./web-apps/kanboard.nix;
   kanidm = runTest ./kanidm.nix;
diff --git a/nixos/tests/k3s/airgap-images.nix b/nixos/tests/k3s/airgap-images.nix
deleted file mode 100644
index 79fd2c77025b..000000000000
--- a/nixos/tests/k3s/airgap-images.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-# A test that imports k3s airgapped images and verifies that all expected images are present
-import ../make-test-python.nix (
-  { lib, k3s, ... }:
-  {
-    name = "${k3s.name}-airgap-images";
-    meta.maintainers = lib.teams.k3s.members;
-
-    nodes.machine = _: {
-      # k3s uses enough resources the default vm fails.
-      virtualisation.memorySize = 1536;
-      virtualisation.diskSize = 4096;
-
-      services.k3s = {
-        enable = true;
-        role = "server";
-        package = k3s;
-        # Slightly reduce resource usage
-        extraFlags = [
-          "--disable coredns"
-          "--disable local-storage"
-          "--disable metrics-server"
-          "--disable servicelb"
-          "--disable traefik"
-        ];
-        images = [ k3s.airgap-images ];
-      };
-    };
-
-    testScript = ''
-      machine.wait_for_unit("k3s")
-      machine.wait_until_succeeds("journalctl -r --no-pager -u k3s | grep \"Imported images from /var/lib/rancher/k3s/agent/images/\"")
-    '';
-  }
-)
diff --git a/nixos/tests/k3s/auto-deploy-charts.nix b/nixos/tests/k3s/auto-deploy-charts.nix
deleted file mode 100644
index b5d1a31f3c60..000000000000
--- a/nixos/tests/k3s/auto-deploy-charts.nix
+++ /dev/null
@@ -1,204 +0,0 @@
-# Tests whether container images are imported and auto deploying Helm charts,
-# including the bundled traefik, work
-import ../make-test-python.nix (
-  {
-    k3s,
-    lib,
-    pkgs,
-    ...
-  }:
-  let
-    testImageEnv = pkgs.buildEnv {
-      name = "k3s-pause-image-env";
-      paths = with pkgs; [
-        busybox
-        hello
-      ];
-    };
-    testImage = pkgs.dockerTools.buildImage {
-      name = "test.local/test";
-      tag = "local";
-      # Slightly reduces the time needed to import image
-      compressor = "zstd";
-      copyToRoot = testImageEnv;
-    };
-    # pack the test helm chart as a .tgz archive
-    package =
-      pkgs.runCommand "k3s-test-chart.tgz"
-        {
-          nativeBuildInputs = [ pkgs.kubernetes-helm ];
-          chart = builtins.toJSON {
-            name = "k3s-test-chart";
-            version = "0.1.0";
-          };
-          values = builtins.toJSON {
-            restartPolicy = "Never";
-            runCommand = "";
-            image = {
-              repository = "foo";
-              tag = "1.0.0";
-            };
-          };
-          job = builtins.toJSON {
-            apiVersion = "batch/v1";
-            kind = "Job";
-            metadata = {
-              name = "{{ .Release.Name }}";
-              namespace = "{{ .Release.Namespace }}";
-            };
-            spec = {
-              template = {
-                spec = {
-                  containers = [
-                    {
-                      name = "test";
-                      image = "{{ .Values.image.repository }}:{{ .Values.image.tag }}";
-                      command = [ "sh" ];
-                      args = [
-                        "-c"
-                        "{{ .Values.runCommand }}"
-                      ];
-                    }
-                  ];
-                  restartPolicy = "{{ .Values.restartPolicy }}";
-                };
-              };
-            };
-          };
-          passAsFile = [
-            "values"
-            "chart"
-            "job"
-          ];
-        }
-        ''
-          mkdir -p chart/templates
-          cp "$chartPath" chart/Chart.yaml
-          cp "$valuesPath" chart/values.yaml
-          cp "$jobPath" chart/templates/job.json
-
-          helm package chart
-          mv ./*.tgz $out
-        '';
-    # The common Helm chart that is used in this test
-    testChart = {
-      inherit package;
-      values = {
-        runCommand = "hello";
-        image = {
-          repository = testImage.imageName;
-          tag = testImage.imageTag;
-        };
-      };
-    };
-  in
-  {
-    name = "${k3s.name}-auto-deploy-helm";
-    meta.maintainers = lib.teams.k3s.members;
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        # k3s uses enough resources the default vm fails.
-        virtualisation = {
-          memorySize = 1536;
-          diskSize = 4096;
-        };
-        environment.systemPackages = [ pkgs.yq-go ];
-        services.k3s = {
-          enable = true;
-          package = k3s;
-          # Slightly reduce resource usage
-          extraFlags = [
-            "--disable coredns"
-            "--disable local-storage"
-            "--disable metrics-server"
-            "--disable servicelb"
-          ];
-          images = [
-            # Provides the k3s Helm controller
-            k3s.airgap-images
-            testImage
-          ];
-          autoDeployCharts = {
-            # regular test chart that should get installed
-            hello = testChart;
-            # disabled chart that should not get installed
-            disabled = testChart // {
-              enable = false;
-            };
-            # chart with values set via YAML file
-            values-file = testChart // {
-              # Remove unsafeDiscardStringContext workaround when Nix can convert a string to a path
-              # https://github.com/NixOS/nix/issues/12407
-              values =
-                /.
-                + builtins.unsafeDiscardStringContext (
-                  builtins.toFile "k3s-test-chart-values.yaml" ''
-                    runCommand: "echo 'Hello, file!'"
-                    image:
-                      repository: test.local/test
-                      tag: local
-                  ''
-                );
-            };
-            # advanced chart that should get installed in the "test" namespace with a custom
-            # timeout and overridden values
-            advanced = testChart // {
-              # create the "test" namespace via extraDeploy for testing
-              extraDeploy = [
-                {
-                  apiVersion = "v1";
-                  kind = "Namespace";
-                  metadata.name = "test";
-                }
-              ];
-              extraFieldDefinitions = {
-                spec = {
-                  # overwrite chart values
-                  valuesContent = ''
-                    runCommand: "echo 'advanced hello'"
-                    image:
-                      repository: ${testImage.imageName}
-                      tag: ${testImage.imageTag}
-                  '';
-                  # overwrite the chart namespace
-                  targetNamespace = "test";
-                  # set a custom timeout
-                  timeout = "69s";
-                };
-              };
-            };
-          };
-        };
-      };
-
-    testScript = # python
-      ''
-        import json
-
-        machine.wait_for_unit("k3s")
-        # check existence/absence of chart manifest files
-        machine.succeed("test -e /var/lib/rancher/k3s/server/manifests/hello.yaml")
-        machine.succeed("test ! -e /var/lib/rancher/k3s/server/manifests/disabled.yaml")
-        machine.succeed("test -e /var/lib/rancher/k3s/server/manifests/values-file.yaml")
-        machine.succeed("test -e /var/lib/rancher/k3s/server/manifests/advanced.yaml")
-        # check that the timeout is set correctly, select only the first doc in advanced.yaml
-        advancedManifest = json.loads(machine.succeed("yq -o json '.items[0]' /var/lib/rancher/k3s/server/manifests/advanced.yaml"))
-        t.assertEqual(advancedManifest["spec"]["timeout"], "69s", "unexpected value for spec.timeout")
-        # wait for test jobs to complete
-        machine.wait_until_succeeds("kubectl wait --for=condition=complete job/hello", timeout=180)
-        machine.wait_until_succeeds("kubectl wait --for=condition=complete job/values-file", timeout=180)
-        machine.wait_until_succeeds("kubectl -n test wait --for=condition=complete job/advanced", timeout=180)
-        # check output of test jobs
-        hello_output = machine.succeed("kubectl logs -l batch.kubernetes.io/job-name=hello")
-        values_file_output = machine.succeed("kubectl logs -l batch.kubernetes.io/job-name=values-file")
-        advanced_output = machine.succeed("kubectl -n test logs -l batch.kubernetes.io/job-name=advanced")
-        # strip the output to remove trailing whitespaces
-        t.assertEqual(hello_output.rstrip(), "Hello, world!", "unexpected output of hello job")
-        t.assertEqual(values_file_output.rstrip(), "Hello, file!", "unexpected output of values file job")
-        t.assertEqual(advanced_output.rstrip(), "advanced hello", "unexpected output of advanced job")
-        # wait for bundled traefik deployment
-        machine.wait_until_succeeds("kubectl -n kube-system rollout status deployment traefik", timeout=180)
-      '';
-  }
-)
diff --git a/nixos/tests/k3s/auto-deploy.nix b/nixos/tests/k3s/auto-deploy.nix
deleted file mode 100644
index d8ca4822abf0..000000000000
--- a/nixos/tests/k3s/auto-deploy.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-# Tests whether container images are imported and auto deploying manifests work
-import ../make-test-python.nix (
-  {
-    pkgs,
-    lib,
-    k3s,
-    ...
-  }:
-  let
-    pauseImageEnv = pkgs.buildEnv {
-      name = "k3s-pause-image-env";
-      paths = with pkgs; [
-        tini
-        (hiPrio coreutils)
-        busybox
-      ];
-    };
-    pauseImage = pkgs.dockerTools.buildImage {
-      name = "test.local/pause";
-      tag = "local";
-      copyToRoot = pauseImageEnv;
-      config.Entrypoint = [
-        "/bin/tini"
-        "--"
-        "/bin/sleep"
-        "inf"
-      ];
-    };
-    helloImage = pkgs.dockerTools.buildImage {
-      name = "test.local/hello";
-      tag = "local";
-      copyToRoot = pkgs.hello;
-      config.Entrypoint = [ "${pkgs.hello}/bin/hello" ];
-    };
-  in
-  {
-    name = "${k3s.name}-auto-deploy";
-
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        environment.systemPackages = [ k3s ];
-
-        # k3s uses enough resources the default vm fails.
-        virtualisation.memorySize = 1536;
-        virtualisation.diskSize = 4096;
-
-        services.k3s.enable = true;
-        services.k3s.role = "server";
-        services.k3s.package = k3s;
-        # Slightly reduce resource usage
-        services.k3s.extraFlags = [
-          "--disable coredns"
-          "--disable local-storage"
-          "--disable metrics-server"
-          "--disable servicelb"
-          "--disable traefik"
-          "--pause-image test.local/pause:local"
-        ];
-        services.k3s.images = [
-          pauseImage
-          helloImage
-        ];
-        services.k3s.manifests = {
-          absent = {
-            enable = false;
-            content = {
-              apiVersion = "v1";
-              kind = "Namespace";
-              metadata.name = "absent";
-            };
-          };
-
-          present = {
-            target = "foo-namespace.yaml";
-            content = {
-              apiVersion = "v1";
-              kind = "Namespace";
-              metadata.name = "foo";
-            };
-          };
-
-          hello.content = {
-            apiVersion = "batch/v1";
-            kind = "Job";
-            metadata.name = "hello";
-            spec = {
-              template.spec = {
-                containers = [
-                  {
-                    name = "hello";
-                    image = "test.local/hello:local";
-                  }
-                ];
-                restartPolicy = "OnFailure";
-              };
-            };
-          };
-        };
-      };
-
-    testScript = # python
-      ''
-        start_all()
-
-        machine.wait_for_unit("k3s")
-        # check existence of the manifest files
-        machine.fail("ls /var/lib/rancher/k3s/server/manifests/absent.yaml")
-        machine.succeed("ls /var/lib/rancher/k3s/server/manifests/foo-namespace.yaml")
-        machine.succeed("ls /var/lib/rancher/k3s/server/manifests/hello.yaml")
-
-        # check if container images got imported
-        machine.wait_until_succeeds("crictl img | grep 'test\.local/pause'")
-        machine.wait_until_succeeds("crictl img | grep 'test\.local/hello'")
-
-        # check if resources of manifests got created
-        machine.wait_until_succeeds("kubectl get ns foo")
-        machine.wait_until_succeeds("kubectl wait --for=condition=complete job/hello")
-        machine.fail("kubectl get ns absent")
-      '';
-
-    meta.maintainers = lib.teams.k3s.members;
-  }
-)
diff --git a/nixos/tests/k3s/containerd-config.nix b/nixos/tests/k3s/containerd-config.nix
deleted file mode 100644
index 0ebfd4dac347..000000000000
--- a/nixos/tests/k3s/containerd-config.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-# A test that containerdConfigTemplate settings get written to containerd/config.toml
-import ../make-test-python.nix (
-  {
-    pkgs,
-    lib,
-    k3s,
-    ...
-  }:
-  let
-    nodeName = "test";
-  in
-  {
-    name = "${k3s.name}-containerd-config";
-    nodes.machine =
-      { ... }:
-      {
-        environment.systemPackages = [ pkgs.jq ];
-        # k3s uses enough resources the default vm fails.
-        virtualisation.memorySize = 1536;
-        virtualisation.diskSize = 4096;
-
-        services.k3s = {
-          enable = true;
-          package = k3s;
-          # Slightly reduce resource usage
-          extraFlags = [
-            "--disable coredns"
-            "--disable local-storage"
-            "--disable metrics-server"
-            "--disable servicelb"
-            "--disable traefik"
-            "--node-name ${nodeName}"
-          ];
-          containerdConfigTemplate = ''
-            # Base K3s config
-            {{ template "base" . }}
-
-            # MAGIC COMMENT
-          '';
-        };
-      };
-
-    testScript = # python
-      ''
-        start_all()
-        machine.wait_for_unit("k3s")
-        # wait until the node is ready
-        machine.wait_until_succeeds(r"""kubectl get node ${nodeName} -ojson | jq -e '.status.conditions[] | select(.type == "Ready") | .status == "True"'""")
-        # test whether the config template file contains the magic comment
-        out=machine.succeed("cat /var/lib/rancher/k3s/agent/etc/containerd/config.toml.tmpl")
-        t.assertIn("MAGIC COMMENT", out, "the containerd config template does not contain the magic comment")
-        # test whether the config file contains the magic comment
-        out=machine.succeed("cat /var/lib/rancher/k3s/agent/etc/containerd/config.toml")
-        t.assertIn("MAGIC COMMENT", out, "the containerd config does not contain the magic comment")
-      '';
-
-    meta.maintainers = lib.teams.k3s.members;
-  }
-)
diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
deleted file mode 100644
index 8d4203c1fb79..000000000000
--- a/nixos/tests/k3s/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  system ? builtins.currentSystem,
-  pkgs ? import ../../.. { inherit system; },
-  lib ? pkgs.lib,
-}:
-let
-  allK3s = lib.filterAttrs (
-    n: _: lib.strings.hasPrefix "k3s_" n && (builtins.tryEval pkgs.${n}).success
-  ) pkgs;
-in
-{
-  airgap-images = lib.mapAttrs (
-    _: k3s: import ./airgap-images.nix { inherit system pkgs k3s; }
-  ) allK3s;
-  auto-deploy = lib.mapAttrs (_: k3s: import ./auto-deploy.nix { inherit system pkgs k3s; }) allK3s;
-  auto-deploy-charts = lib.mapAttrs (
-    _: k3s: import ./auto-deploy-charts.nix { inherit system pkgs k3s; }
-  ) allK3s;
-  containerd-config = lib.mapAttrs (
-    _: k3s: import ./containerd-config.nix { inherit system pkgs k3s; }
-  ) allK3s;
-  etcd = lib.mapAttrs (
-    _: k3s:
-    import ./etcd.nix {
-      inherit system pkgs k3s;
-      inherit (pkgs) etcd;
-    }
-  ) allK3s;
-  kubelet-config = lib.mapAttrs (
-    _: k3s: import ./kubelet-config.nix { inherit system pkgs k3s; }
-  ) allK3s;
-  multi-node = lib.mapAttrs (_: k3s: import ./multi-node.nix { inherit system pkgs k3s; }) allK3s;
-  single-node = lib.mapAttrs (_: k3s: import ./single-node.nix { inherit system pkgs k3s; }) allK3s;
-}
diff --git a/nixos/tests/k3s/etcd.nix b/nixos/tests/k3s/etcd.nix
deleted file mode 100644
index a44de1f6233f..000000000000
--- a/nixos/tests/k3s/etcd.nix
+++ /dev/null
@@ -1,126 +0,0 @@
-# Tests K3s with Etcd backend
-import ../make-test-python.nix (
-  {
-    pkgs,
-    lib,
-    k3s,
-    etcd,
-    ...
-  }:
-
-  {
-    name = "${k3s.name}-etcd";
-
-    nodes = {
-
-      etcd =
-        { ... }:
-        {
-          services.etcd = {
-            enable = true;
-            openFirewall = true;
-            listenClientUrls = [
-              "http://192.168.1.1:2379"
-              "http://127.0.0.1:2379"
-            ];
-            listenPeerUrls = [ "http://192.168.1.1:2380" ];
-            initialAdvertisePeerUrls = [ "http://192.168.1.1:2380" ];
-            initialCluster = [ "etcd=http://192.168.1.1:2380" ];
-          };
-          networking = {
-            useDHCP = false;
-            defaultGateway = "192.168.1.1";
-            interfaces.eth1.ipv4.addresses = pkgs.lib.mkForce [
-              {
-                address = "192.168.1.1";
-                prefixLength = 24;
-              }
-            ];
-          };
-        };
-
-      k3s =
-        { pkgs, ... }:
-        {
-          environment.systemPackages = with pkgs; [ jq ];
-          # k3s uses enough resources the default vm fails.
-          virtualisation.memorySize = 1536;
-          virtualisation.diskSize = 4096;
-
-          services.k3s = {
-            enable = true;
-            role = "server";
-            package = k3s;
-            extraFlags = [
-              "--datastore-endpoint=\"http://192.168.1.1:2379\""
-              "--disable coredns"
-              "--disable local-storage"
-              "--disable metrics-server"
-              "--disable servicelb"
-              "--disable traefik"
-              "--node-ip 192.168.1.2"
-            ];
-          };
-
-          networking = {
-            firewall = {
-              allowedTCPPorts = [
-                2379
-                2380
-                6443
-              ];
-              allowedUDPPorts = [ 8472 ];
-            };
-            useDHCP = false;
-            defaultGateway = "192.168.1.2";
-            interfaces.eth1.ipv4.addresses = pkgs.lib.mkForce [
-              {
-                address = "192.168.1.2";
-                prefixLength = 24;
-              }
-            ];
-          };
-        };
-    };
-
-    testScript = # python
-      ''
-        with subtest("should start etcd"):
-            etcd.start()
-            etcd.wait_for_unit("etcd.service")
-
-        with subtest("should wait for etcdctl endpoint status to succeed"):
-            etcd.wait_until_succeeds("etcdctl endpoint status")
-
-        with subtest("should wait for etcdctl endpoint health to succeed"):
-            etcd.wait_until_succeeds("etcdctl endpoint health")
-
-        with subtest("should start k3s"):
-            k3s.start()
-            k3s.wait_for_unit("k3s")
-
-        with subtest("should test if kubectl works"):
-            k3s.wait_until_succeeds("k3s kubectl get node")
-
-        with subtest("should wait for service account to show up; takes a sec"):
-            k3s.wait_until_succeeds("k3s kubectl get serviceaccount default")
-
-        with subtest("should create a sample secret object"):
-            k3s.succeed("k3s kubectl create secret generic nixossecret --from-literal thesecret=abacadabra")
-
-        with subtest("should check if secret is correct"):
-            k3s.wait_until_succeeds("[[ $(kubectl get secrets nixossecret -o json | jq -r .data.thesecret | base64 -d) == abacadabra ]]")
-
-        with subtest("should have a secret in database"):
-            etcd.wait_until_succeeds("[[ $(etcdctl get /registry/secrets/default/nixossecret | head -c1 | wc -c) -ne 0 ]]")
-
-        with subtest("should delete the secret"):
-            k3s.succeed("k3s kubectl delete secret nixossecret")
-
-        with subtest("should not have a secret in database"):
-            etcd.wait_until_fails("[[ $(etcdctl get /registry/secrets/default/nixossecret | head -c1 | wc -c) -ne 0 ]]")
-      '';
-
-    meta.maintainers = etcd.meta.maintainers ++ lib.teams.k3s.members;
-  }
-)
diff --git a/nixos/tests/k3s/kubelet-config.nix b/nixos/tests/k3s/kubelet-config.nix
deleted file mode 100644
index f5aacd22a13f..000000000000
--- a/nixos/tests/k3s/kubelet-config.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-# A test that sets extra kubelet configuration and enables graceful node shutdown
-import ../make-test-python.nix (
-  {
-    pkgs,
-    lib,
-    k3s,
-    ...
-  }:
-  let
-    nodeName = "test";
-    shutdownGracePeriod = "1m13s";
-    shutdownGracePeriodCriticalPods = "13s";
-    podsPerCore = 3;
-    memoryThrottlingFactor = 0.69;
-    containerLogMaxSize = "5Mi";
-  in
-  {
-    name = "${k3s.name}-kubelet-config";
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        environment.systemPackages = [ pkgs.jq ];
-
-        # k3s uses enough resources the default vm fails.
-        virtualisation.memorySize = 1536;
-        virtualisation.diskSize = 4096;
-
-        services.k3s = {
-          enable = true;
-          package = k3s;
-          # Slightly reduce resource usage
-          extraFlags = [
-            "--disable coredns"
-            "--disable local-storage"
-            "--disable metrics-server"
-            "--disable servicelb"
-            "--disable traefik"
-            "--node-name ${nodeName}"
-          ];
-          gracefulNodeShutdown = {
-            enable = true;
-            inherit shutdownGracePeriod shutdownGracePeriodCriticalPods;
-          };
-          extraKubeletConfig = {
-            inherit podsPerCore memoryThrottlingFactor containerLogMaxSize;
-          };
-        };
-      };
-
-    testScript = # python
-      ''
-        import json
-
-        start_all()
-        machine.wait_for_unit("k3s")
-        # wait until the node is ready
-        machine.wait_until_succeeds(r"""kubectl get node ${nodeName} -ojson | jq -e '.status.conditions[] | select(.type == "Ready") | .status == "True"'""")
-        # test whether the kubelet registered an inhibitor lock
-        machine.succeed("systemd-inhibit --list --no-legend | grep \"kubelet.*k3s-server.*shutdown\"")
-        # run kubectl proxy in the background, close stdout through redirection to not wait for the command to finish
-        machine.execute("kubectl proxy --address 127.0.0.1 --port=8001 >&2 &")
-        machine.wait_until_succeeds("nc -z 127.0.0.1 8001")
-        # get the kubeletconfig
-        kubelet_config=json.loads(machine.succeed("curl http://127.0.0.1:8001/api/v1/nodes/${nodeName}/proxy/configz | jq '.kubeletconfig'"))
-
-        with subtest("Kubelet config values are set correctly"):
-          t.assertEqual(kubelet_config["shutdownGracePeriod"], "${shutdownGracePeriod}")
-          t.assertEqual(kubelet_config["shutdownGracePeriodCriticalPods"], "${shutdownGracePeriodCriticalPods}")
-          t.assertEqual(kubelet_config["podsPerCore"], ${toString podsPerCore})
-          t.assertEqual(kubelet_config["memoryThrottlingFactor"], ${toString memoryThrottlingFactor})
-          t.assertEqual(kubelet_config["containerLogMaxSize"],"${containerLogMaxSize}")
-      '';
-
-    meta.maintainers = lib.teams.k3s.members;
-  }
-)
diff --git a/nixos/tests/k3s/multi-node.nix b/nixos/tests/k3s/multi-node.nix
deleted file mode 100644
index fdf825a3c103..000000000000
--- a/nixos/tests/k3s/multi-node.nix
+++ /dev/null
@@ -1,200 +0,0 @@
-# A test that runs a multi-node k3s cluster and verify pod networking works across nodes
-import ../make-test-python.nix (
-  {
-    pkgs,
-    lib,
-    k3s,
-    ...
-  }:
-  let
-    imageEnv = pkgs.buildEnv {
-      name = "k3s-pause-image-env";
-      paths = with pkgs; [
-        tini
-        bashInteractive
-        coreutils
-        socat
-      ];
-    };
-    pauseImage = pkgs.dockerTools.buildImage {
-      name = "test.local/pause";
-      tag = "local";
-      copyToRoot = imageEnv;
-      config.Entrypoint = [
-        "/bin/tini"
-        "--"
-        "/bin/sleep"
-        "inf"
-      ];
-    };
-    # A daemonset that responds 'server' on port 8000
-    networkTestDaemonset = pkgs.writeText "test.yml" ''
-      apiVersion: apps/v1
-      kind: DaemonSet
-      metadata:
-        name: test
-        labels:
-          name: test
-      spec:
-        selector:
-          matchLabels:
-            name: test
-        template:
-          metadata:
-            labels:
-              name: test
-          spec:
-            containers:
-            - name: test
-              image: test.local/pause:local
-              imagePullPolicy: Never
-              resources:
-                limits:
-                  memory: 20Mi
-              command: ["socat", "TCP4-LISTEN:8000,fork", "EXEC:echo server"]
-    '';
-    tokenFile = pkgs.writeText "token" "p@s$w0rd";
-  in
-  {
-    name = "${k3s.name}-multi-node";
-
-    nodes = {
-      server =
-        { nodes, pkgs, ... }:
-        {
-          environment.systemPackages = with pkgs; [
-            gzip
-            jq
-          ];
-          # k3s uses enough resources the default vm fails.
-          virtualisation.memorySize = 1536;
-          virtualisation.diskSize = 4096;
-
-          services.k3s = {
-            inherit tokenFile;
-            enable = true;
-            role = "server";
-            package = k3s;
-            images = [ pauseImage ];
-            clusterInit = true;
-            extraFlags = [
-              "--disable coredns"
-              "--disable local-storage"
-              "--disable metrics-server"
-              "--disable servicelb"
-              "--disable traefik"
-              "--pause-image test.local/pause:local"
-              "--node-ip ${nodes.server.networking.primaryIPAddress}"
-              # The interface selection logic of flannel would normally use eth0, as the nixos
-              # testing driver sets a default route via dev eth0. However, in test setups we
-              # have to use eth1 for inter-node communication.
-              "--flannel-iface eth1"
-            ];
-          };
-          networking.firewall.allowedTCPPorts = [
-            2379
-            2380
-            6443
-          ];
-          networking.firewall.allowedUDPPorts = [ 8472 ];
-        };
-
-      server2 =
-        { nodes, pkgs, ... }:
-        {
-          environment.systemPackages = with pkgs; [
-            gzip
-            jq
-          ];
-          virtualisation.memorySize = 1536;
-          virtualisation.diskSize = 4096;
-
-          services.k3s = {
-            inherit tokenFile;
-            enable = true;
-            package = k3s;
-            images = [ pauseImage ];
-            serverAddr = "https://${nodes.server.networking.primaryIPAddress}:6443";
-            clusterInit = false;
-            extraFlags = [
-              "--disable coredns"
-              "--disable local-storage"
-              "--disable metrics-server"
-              "--disable servicelb"
-              "--disable traefik"
-              "--pause-image test.local/pause:local"
-              "--node-ip ${nodes.server2.networking.primaryIPAddress}"
-              "--flannel-iface eth1"
-            ];
-          };
-          networking.firewall.allowedTCPPorts = [
-            2379
-            2380
-            6443
-          ];
-          networking.firewall.allowedUDPPorts = [ 8472 ];
-        };
-
-      agent =
-        { nodes, pkgs, ... }:
-        {
-          virtualisation.memorySize = 1024;
-          virtualisation.diskSize = 2048;
-          services.k3s = {
-            inherit tokenFile;
-            enable = true;
-            role = "agent";
-            package = k3s;
-            images = [ pauseImage ];
-            serverAddr = "https://${nodes.server2.networking.primaryIPAddress}:6443";
-            extraFlags = [
-              "--pause-image test.local/pause:local"
-              "--node-ip ${nodes.agent.networking.primaryIPAddress}"
-              "--flannel-iface eth1"
-            ];
-          };
-          networking.firewall.allowedTCPPorts = [ 6443 ];
-          networking.firewall.allowedUDPPorts = [ 8472 ];
-        };
-    };
-
-    testScript = # python
-      ''
-        start_all()
-
-        machines = [server, server2, agent]
-        for m in machines:
-            m.wait_for_unit("k3s")
-
-        # wait for the agent to show up
-        server.wait_until_succeeds("k3s kubectl get node agent")
-
-        for m in machines:
-            m.succeed("k3s check-config")
-
-        server.succeed("k3s kubectl cluster-info")
-        # Also wait for our service account to show up; it takes a sec
-        server.wait_until_succeeds("k3s kubectl get serviceaccount default")
-
-        # Now create a pod on each node via a daemonset and verify they can talk to each other.
-        server.succeed("k3s kubectl apply -f ${networkTestDaemonset}")
-        server.wait_until_succeeds(f'[ "$(k3s kubectl get ds test -o json | jq .status.numberReady)" -eq {len(machines)} ]')
-
-        # Get pod IPs
-        pods = server.succeed("k3s kubectl get po -o json | jq '.items[].metadata.name' -r").splitlines()
-        pod_ips = [server.succeed(f"k3s kubectl get po {name} -o json | jq '.status.podIP' -cr").strip() for name in pods]
-
-        # Verify each server can ping each pod ip
-        for pod_ip in pod_ips:
-            server.succeed(f"ping -c 1 {pod_ip}")
-            server2.succeed(f"ping -c 1 {pod_ip}")
-            agent.succeed(f"ping -c 1 {pod_ip}")
-            # Verify the pods can talk to each other
-            for pod in pods:
-                resp = server.succeed(f"k3s kubectl exec {pod} -- socat TCP:{pod_ip}:8000 -")
-                t.assertEqual(resp.strip(), "server")
-      '';
-
-    meta.maintainers = lib.teams.k3s.members;
-  }
-)
diff --git a/nixos/tests/k3s/single-node.nix b/nixos/tests/k3s/single-node.nix
deleted file mode 100644
index 4ce38f5ceef0..000000000000
--- a/nixos/tests/k3s/single-node.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-# A test that runs a single node k3s cluster and verify a pod can run
-import ../make-test-python.nix (
-  {
-    pkgs,
-    lib,
-    k3s,
-    ...
-  }:
-  let
-    imageEnv = pkgs.buildEnv {
-      name = "k3s-pause-image-env";
-      paths = with pkgs; [
-        tini
-        (hiPrio coreutils)
-        busybox
-      ];
-    };
-    pauseImage = pkgs.dockerTools.streamLayeredImage {
-      name = "test.local/pause";
-      tag = "local";
-      contents = imageEnv;
-      config.Entrypoint = [
-        "/bin/tini"
-        "--"
-        "/bin/sleep"
-        "inf"
-      ];
-    };
-    testPodYaml = pkgs.writeText "test.yml" ''
-      apiVersion: v1
-      kind: Pod
-      metadata:
-        name: test
-      spec:
-        containers:
-        - name: test
-          image: test.local/pause:local
-          imagePullPolicy: Never
-          command: ["sh", "-c", "sleep inf"]
-    '';
-  in
-  {
-    name = "${k3s.name}-single-node";
-
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        environment.systemPackages = with pkgs; [
-          k3s
-          gzip
-        ];
-
-        # k3s uses enough resources the default vm fails.
-        virtualisation.memorySize = 1536;
-        virtualisation.diskSize = 4096;
-
-        services.k3s.enable = true;
-        services.k3s.role = "server";
-        services.k3s.package = k3s;
-        # Slightly reduce resource usage
-        services.k3s.extraFlags = [
-          "--disable coredns"
-          "--disable local-storage"
-          "--disable metrics-server"
-          "--disable servicelb"
-          "--disable traefik"
-          "--pause-image test.local/pause:local"
-        ];
-
-        users.users = {
-          noprivs = {
-            isNormalUser = true;
-            description = "Can't access k3s by default";
-            password = "*";
-          };
-        };
-      };
-
-    testScript = # python
-      ''
-        start_all()
-
-        machine.wait_for_unit("k3s")
-        machine.succeed("kubectl cluster-info")
-        machine.fail("sudo -u noprivs kubectl cluster-info")
-        machine.succeed("k3s check-config")
-        machine.succeed(
-            "${pauseImage} | ctr image import -"
-        )
-
-        # Also wait for our service account to show up; it takes a sec
-        machine.wait_until_succeeds("kubectl get serviceaccount default")
-        machine.succeed("kubectl apply -f ${testPodYaml}")
-        machine.succeed("kubectl wait --for 'condition=Ready' pod/test")
-        machine.succeed("kubectl delete -f ${testPodYaml}")
-
-        # regression test for #176445
-        machine.fail("journalctl -o cat -u k3s.service | grep 'ipset utility not found'")
-
-        with subtest("Run k3s-killall"):
-            # Call the killall script with a clean path to assert that
-            # all required commands are wrapped
-            output = machine.succeed("PATH= ${k3s}/bin/k3s-killall.sh 2>&1 | tee /dev/stderr")
-            t.assertNotIn("command not found", output, "killall script contains unknown command")
-
-            # Check that killall cleaned up properly
-            machine.fail("systemctl is-active k3s.service")
-            machine.fail("systemctl list-units | grep containerd")
-            machine.fail("ip link show | awk -F': ' '{print $2}' | grep -e flannel -e cni0")
-            machine.fail("ip netns show | grep cni-")
-      '';
-
-    meta.maintainers = lib.teams.k3s.members;
-  }
-)
diff --git a/nixos/tests/rancher/airgap-images.nix b/nixos/tests/rancher/airgap-images.nix
new file mode 100644
index 000000000000..0cb5bfabdd19
--- /dev/null
+++ b/nixos/tests/rancher/airgap-images.nix
@@ -0,0 +1,38 @@
+# A test that imports k3s airgapped images and verifies that all expected images are present
+import ../make-test-python.nix (
+  {
+    lib,
+    rancherDistro,
+    rancherPackage,
+    serviceName,
+    disabledComponents,
+    ...
+  }:
+  {
+    name = "${rancherPackage.name}-airgap-images";
+    meta.maintainers = lib.teams.k3s.members;
+
+    nodes.machine = _: {
+      # k3s uses enough resources the default vm fails.
+      virtualisation.memorySize = 1536;
+      virtualisation.diskSize = 4096;
+
+      services.${rancherDistro} = {
+        enable = true;
+        role = "server";
+        package = rancherPackage;
+        disable = disabledComponents;
+        images =
+          {
+            k3s = [ rancherPackage.airgap-images ];
+          }
+          .${rancherDistro};
+      };
+    };
+
+    testScript = ''
+      machine.wait_for_unit("${serviceName}")
+      machine.wait_until_succeeds("journalctl -r --no-pager -u ${serviceName} | grep \"Imported images from /var/lib/rancher/${rancherDistro}/agent/images/\"")
+    '';
+  }
+)
diff --git a/nixos/tests/rancher/auto-deploy-charts.nix b/nixos/tests/rancher/auto-deploy-charts.nix
new file mode 100644
index 000000000000..848a88c345b9
--- /dev/null
+++ b/nixos/tests/rancher/auto-deploy-charts.nix
@@ -0,0 +1,218 @@
+# Tests whether container images are imported and auto deploying Helm charts,
+# including the bundled traefik or ingress-nginx, work
+import ../make-test-python.nix (
+  {
+    pkgs,
+    lib,
+    rancherDistro,
+    rancherPackage,
+    serviceName,
+    disabledComponents,
+    ...
+  }:
+  let
+    testImageEnv = pkgs.buildEnv {
+      name = "${rancherDistro}-pause-image-env";
+      paths = with pkgs; [
+        busybox
+        hello
+      ];
+    };
+    testImage = pkgs.dockerTools.buildImage {
+      name = "test.local/test";
+      tag = "local";
+      # Slightly reduces the time needed to import image
+      compressor = "zstd";
+      copyToRoot = testImageEnv;
+    };
+    # pack the test helm chart as a .tgz archive
+    package =
+      pkgs.runCommand "${rancherDistro}-test-chart.tgz"
+        {
+          nativeBuildInputs = [ pkgs.kubernetes-helm ];
+          chart = builtins.toJSON {
+            name = "${rancherDistro}-test-chart";
+            version = "0.1.0";
+          };
+          values = builtins.toJSON {
+            restartPolicy = "Never";
+            runCommand = "";
+            image = {
+              repository = "foo";
+              tag = "1.0.0";
+            };
+          };
+          job = builtins.toJSON {
+            apiVersion = "batch/v1";
+            kind = "Job";
+            metadata = {
+              name = "{{ .Release.Name }}";
+              namespace = "{{ .Release.Namespace }}";
+            };
+            spec = {
+              template = {
+                spec = {
+                  containers = [
+                    {
+                      name = "test";
+                      image = "{{ .Values.image.repository }}:{{ .Values.image.tag }}";
+                      command = [ "sh" ];
+                      args = [
+                        "-c"
+                        "{{ .Values.runCommand }}"
+                      ];
+                    }
+                  ];
+                  restartPolicy = "{{ .Values.restartPolicy }}";
+                };
+              };
+            };
+          };
+          passAsFile = [
+            "values"
+            "chart"
+            "job"
+          ];
+        }
+        ''
+          mkdir -p chart/templates
+          cp "$chartPath" chart/Chart.yaml
+          cp "$valuesPath" chart/values.yaml
+          cp "$jobPath" chart/templates/job.json
+
+          helm package chart
+          mv ./*.tgz $out
+        '';
+    # The common Helm chart that is used in this test
+    testChart = {
+      inherit package;
+      values = {
+        runCommand = "hello";
+        image = {
+          repository = testImage.imageName;
+          tag = testImage.imageTag;
+        };
+      };
+    };
+  in
+  {
+    name = "${rancherPackage.name}-auto-deploy-helm";
+    meta.maintainers = lib.teams.k3s.members;
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        # k3s uses enough resources the default vm fails.
+        virtualisation = {
+          memorySize = 1536;
+          diskSize = 4096;
+        };
+        environment.systemPackages = [ pkgs.yq-go ];
+        services.${rancherDistro} = {
+          enable = true;
+          package = rancherPackage;
+          disable =
+            {
+              k3s = lib.remove "traefik" disabledComponents;
+              rke2 = lib.remove "rke2-ingress-nginx" disabledComponents;
+            }
+            .${rancherDistro};
+          images = [
+            {
+              # Provides the k3s Helm controller
+              k3s = rancherPackage.airgap-images;
+              rke2 = rancherPackage.images-core-linux-amd64-tar-zst;
+            }
+            .${rancherDistro}
+
+            testImage
+          ];
+          autoDeployCharts = {
+            # regular test chart that should get installed
+            hello = testChart;
+            # disabled chart that should not get installed
+            disabled = testChart // {
+              enable = false;
+            };
+            # chart with values set via YAML file
+            values-file = testChart // {
+              # Remove unsafeDiscardStringContext workaround when Nix can convert a string to a path
+              # https://github.com/NixOS/nix/issues/12407
+              values =
+                /.
+                + builtins.unsafeDiscardStringContext (
+                  builtins.toFile "${rancherDistro}-test-chart-values.yaml" ''
+                    runCommand: "echo 'Hello, file!'"
+                    image:
+                      repository: test.local/test
+                      tag: local
+                  ''
+                );
+            };
+            # advanced chart that should get installed in the "test" namespace with a custom
+            # timeout and overridden values
+            advanced = testChart // {
+              # create the "test" namespace via extraDeploy for testing
+              extraDeploy = [
+                {
+                  apiVersion = "v1";
+                  kind = "Namespace";
+                  metadata.name = "test";
+                }
+              ];
+              extraFieldDefinitions = {
+                spec = {
+                  # overwrite chart values
+                  valuesContent = ''
+                    runCommand: "echo 'advanced hello'"
+                    image:
+                      repository: ${testImage.imageName}
+                      tag: ${testImage.imageTag}
+                  '';
+                  # overwrite the chart namespace
+                  targetNamespace = "test";
+                  # set a custom timeout
+                  timeout = "69s";
+                };
+              };
+            };
+          };
+        };
+      };
+
+    testScript = # python
+      ''
+        import json
+
+        machine.wait_for_unit("${serviceName}")
+        # check existence/absence of chart manifest files
+        machine.succeed("test -e /var/lib/rancher/${rancherDistro}/server/manifests/hello.yaml")
+        machine.succeed("test ! -e /var/lib/rancher/${rancherDistro}/server/manifests/disabled.yaml")
+        machine.succeed("test -e /var/lib/rancher/${rancherDistro}/server/manifests/values-file.yaml")
+        machine.succeed("test -e /var/lib/rancher/${rancherDistro}/server/manifests/advanced.yaml")
+        # check that the timeout is set correctly, select only the first doc in advanced.yaml
+        advancedManifest = json.loads(machine.succeed("yq -o json '.items[0]' /var/lib/rancher/${rancherDistro}/server/manifests/advanced.yaml"))
+        t.assertEqual(advancedManifest["spec"]["timeout"], "69s", "unexpected value for spec.timeout")
+        # wait for test jobs to complete
+        machine.wait_until_succeeds("kubectl wait --for=condition=complete job/hello", timeout=180)
+        machine.wait_until_succeeds("kubectl wait --for=condition=complete job/values-file", timeout=180)
+        machine.wait_until_succeeds("kubectl -n test wait --for=condition=complete job/advanced", timeout=180)
+        # check output of test jobs
+        hello_output = machine.succeed("kubectl logs -l batch.kubernetes.io/job-name=hello")
+        values_file_output = machine.succeed("kubectl logs -l batch.kubernetes.io/job-name=values-file")
+        advanced_output = machine.succeed("kubectl -n test logs -l batch.kubernetes.io/job-name=advanced")
+        # strip the output to remove trailing whitespaces
+        t.assertEqual(hello_output.rstrip(), "Hello, world!", "unexpected output of hello job")
+        t.assertEqual(values_file_output.rstrip(), "Hello, file!", "unexpected output of values file job")
+        t.assertEqual(advanced_output.rstrip(), "advanced hello", "unexpected output of advanced job")
+        # wait for bundled ingress deployment
+        ${
+          {
+            k3s = ''
+              machine.wait_until_succeeds("kubectl -n kube-system rollout status deployment traefik", timeout=180)
+            '';
+          }
+          .${rancherDistro}
+        }
+      '';
+  }
+)
diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
new file mode 100644
index 000000000000..74784f159cc9
--- /dev/null
+++ b/nixos/tests/rancher/auto-deploy.nix
@@ -0,0 +1,124 @@
+# Tests whether container images are imported and auto deploying manifests work
+import ../make-test-python.nix (
+  {
+    pkgs,
+    lib,
+    rancherDistro,
+    rancherPackage,
+    serviceName,
+    disabledComponents,
+    ...
+  }:
+  let
+    pauseImageEnv = pkgs.buildEnv {
+      name = "${rancherDistro}-pause-image-env";
+      paths = with pkgs; [
+        tini
+        (lib.hiPrio coreutils)
+        busybox
+      ];
+    };
+    pauseImage = pkgs.dockerTools.buildImage {
+      name = "test.local/pause";
+      tag = "local";
+      copyToRoot = pauseImageEnv;
+      config.Entrypoint = [
+        "/bin/tini"
+        "--"
+        "/bin/sleep"
+        "inf"
+      ];
+    };
+    helloImage = pkgs.dockerTools.buildImage {
+      name = "test.local/hello";
+      tag = "local";
+      copyToRoot = pkgs.hello;
+      config.Entrypoint = [ "${pkgs.hello}/bin/hello" ];
+    };
+  in
+  {
+    name = "${rancherPackage.name}-auto-deploy";
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [ rancherPackage ];
+
+        # k3s uses enough resources the default vm fails.
+        virtualisation.memorySize = 1536;
+        virtualisation.diskSize = 4096;
+
+        services.${rancherDistro} = {
+          enable = true;
+          role = "server";
+          package = rancherPackage;
+          disable = disabledComponents;
+          extraFlags = [
+            "--pause-image test.local/pause:local"
+          ];
+          images = [
+            pauseImage
+            helloImage
+          ];
+          manifests = {
+            absent = {
+              enable = false;
+              content = {
+                apiVersion = "v1";
+                kind = "Namespace";
+                metadata.name = "absent";
+              };
+            };
+
+            present = {
+              target = "foo-namespace.yaml";
+              content = {
+                apiVersion = "v1";
+                kind = "Namespace";
+                metadata.name = "foo";
+              };
+            };
+
+            hello.content = {
+              apiVersion = "batch/v1";
+              kind = "Job";
+              metadata.name = "hello";
+              spec = {
+                template.spec = {
+                  containers = [
+                    {
+                      name = "hello";
+                      image = "test.local/hello:local";
+                    }
+                  ];
+                  restartPolicy = "OnFailure";
+                };
+              };
+            };
+          };
+        };
+      };
+
+    testScript = # python
+      ''
+        start_all()
+
+        machine.wait_for_unit("${serviceName}")
+        # check existence of the manifest files
+        machine.fail("ls /var/lib/rancher/${rancherDistro}/server/manifests/absent.yaml")
+        machine.succeed("ls /var/lib/rancher/${rancherDistro}/server/manifests/foo-namespace.yaml")
+        machine.succeed("ls /var/lib/rancher/${rancherDistro}/server/manifests/hello.yaml")
+
+        # check if container images got imported
+        machine.wait_until_succeeds("crictl img | grep 'test\.local/pause'")
+        machine.wait_until_succeeds("crictl img | grep 'test\.local/hello'")
+
+        # check if resources of manifests got created
+        machine.wait_until_succeeds("kubectl get ns foo")
+        machine.wait_until_succeeds("kubectl wait --for=condition=complete job/hello")
+        machine.fail("kubectl get ns absent")
+      '';
+
+    meta.maintainers = lib.teams.k3s.members;
+  }
+)
diff --git a/nixos/tests/rancher/containerd-config.nix b/nixos/tests/rancher/containerd-config.nix
new file mode 100644
index 000000000000..a4b064edad21
--- /dev/null
+++ b/nixos/tests/rancher/containerd-config.nix
@@ -0,0 +1,55 @@
+# A test that containerdConfigTemplate settings get written to containerd/config.toml
+import ../make-test-python.nix (
+  {
+    pkgs,
+    lib,
+    rancherDistro,
+    rancherPackage,
+    serviceName,
+    disabledComponents,
+    ...
+  }:
+  let
+    nodeName = "test";
+  in
+  {
+    name = "${rancherPackage.name}-containerd-config";
+    nodes.machine =
+      { ... }:
+      {
+        environment.systemPackages = [ pkgs.jq ];
+        # k3s uses enough resources the default vm fails.
+        virtualisation.memorySize = 1536;
+        virtualisation.diskSize = 4096;
+
+        services.${rancherDistro} = {
+          enable = true;
+          package = rancherPackage;
+          disable = disabledComponents;
+          inherit nodeName;
+          containerdConfigTemplate = ''
+            # Base ${rancherDistro} config
+            {{ template "base" . }}
+
+            # MAGIC COMMENT
+          '';
+        };
+      };
+
+    testScript = # python
+      ''
+        start_all()
+        machine.wait_for_unit("${serviceName}")
+        # wait until the node is ready
+        machine.wait_until_succeeds(r"""kubectl get node ${nodeName} -ojson | jq -e '.status.conditions[] | select(.type == "Ready") | .status == "True"'""")
+        # test whether the config template file contains the magic comment
+        out=machine.succeed("cat /var/lib/rancher/${rancherDistro}/agent/etc/containerd/config.toml.tmpl")
+        t.assertIn("MAGIC COMMENT", out, "the containerd config template does not contain the magic comment")
+        # test whether the config file contains the magic comment
+        out=machine.succeed("cat /var/lib/rancher/${rancherDistro}/agent/etc/containerd/config.toml")
+        t.assertIn("MAGIC COMMENT", out, "the containerd config does not contain the magic comment")
+      '';
+
+    meta.maintainers = lib.teams.k3s.members;
+  }
+)
diff --git a/nixos/tests/rancher/default.nix b/nixos/tests/rancher/default.nix
new file mode 100644
index 000000000000..89586b517bfd
--- /dev/null
+++ b/nixos/tests/rancher/default.nix
@@ -0,0 +1,66 @@
+{
+  system ? builtins.currentSystem,
+  pkgs ? import ../../.. { inherit system; },
+  lib ? pkgs.lib,
+  # service/package name to test
+  rancherDistro,
+}:
+let
+  allPackages = lib.filterAttrs (
+    n: pkg: lib.strings.hasPrefix "${rancherDistro}_" n && (builtins.tryEval pkg).success
+  ) pkgs;
+
+  mkTestArgs = rancherPackage: {
+    inherit
+      system
+      pkgs
+      rancherDistro
+      rancherPackage
+      ;
+
+    # systemd service name
+    serviceName =
+      {
+        k3s = "k3s";
+        rke2 = "rke2-server";
+      }
+      .${rancherDistro};
+
+    # list passed to services.*.disable,
+    # for slightly reduced resource usage
+    disabledComponents =
+      {
+        k3s = [
+          "coredns"
+          "local-storage"
+          "metrics-server"
+          "servicelb"
+          "traefik"
+        ];
+        rke2 = [
+          "rke2-coredns"
+          "rke2-metrics-server"
+          "rke2-ingress-nginx"
+          "rke2-snapshot-controller"
+          "rke2-snapshot-controller-crd"
+          "rke2-snapshot-validation-webhook"
+        ];
+      }
+      .${rancherDistro};
+  };
+
+  importTest =
+    path: extraArgs: lib.mapAttrs (_: pkg: import path ((mkTestArgs pkg) // extraArgs)) allPackages;
+in
+{
+  airgap-images = importTest ./airgap-images.nix { };
+  auto-deploy = importTest ./auto-deploy.nix { };
+  auto-deploy-charts = importTest ./auto-deploy-charts.nix { };
+  containerd-config = importTest ./containerd-config.nix { };
+  etcd = importTest ./etcd.nix {
+    inherit (pkgs) etcd;
+  };
+  kubelet-config = importTest ./kubelet-config.nix { };
+  multi-node = importTest ./multi-node.nix { };
+  single-node = importTest ./single-node.nix { };
+}
diff --git a/nixos/tests/rancher/etcd.nix b/nixos/tests/rancher/etcd.nix
new file mode 100644
index 000000000000..2e40472d4911
--- /dev/null
+++ b/nixos/tests/rancher/etcd.nix
@@ -0,0 +1,125 @@
+# Tests K3s with Etcd backend
+import ../make-test-python.nix (
+  {
+    pkgs,
+    lib,
+    rancherDistro,
+    rancherPackage,
+    serviceName,
+    disabledComponents,
+    etcd,
+    ...
+  }:
+
+  {
+    name = "${rancherPackage.name}-etcd";
+
+    nodes = {
+
+      etcd =
+        { ... }:
+        {
+          services.etcd = {
+            enable = true;
+            openFirewall = true;
+            listenClientUrls = [
+              "http://192.168.1.1:2379"
+              "http://127.0.0.1:2379"
+            ];
+            listenPeerUrls = [ "http://192.168.1.1:2380" ];
+            initialAdvertisePeerUrls = [ "http://192.168.1.1:2380" ];
+            initialCluster = [ "etcd=http://192.168.1.1:2380" ];
+          };
+          networking = {
+            useDHCP = false;
+            defaultGateway = "192.168.1.1";
+            interfaces.eth1.ipv4.addresses = pkgs.lib.mkForce [
+              {
+                address = "192.168.1.1";
+                prefixLength = 24;
+              }
+            ];
+          };
+        };
+
+      server =
+        { pkgs, ... }:
+        {
+          environment.systemPackages = with pkgs; [ jq ];
+          # k3s uses enough resources the default vm fails.
+          virtualisation.memorySize = 1536;
+          virtualisation.diskSize = 4096;
+
+          services.${rancherDistro} = {
+            enable = true;
+            role = "server";
+            package = rancherPackage;
+            disable = disabledComponents;
+            nodeIP = "192.168.1.2";
+            extraFlags = [
+              "--datastore-endpoint=\"http://192.168.1.1:2379\""
+            ];
+          };
+
+          networking = {
+            firewall = {
+              allowedTCPPorts = [
+                2379
+                2380
+                6443
+              ];
+              allowedUDPPorts = [ 8472 ];
+            };
+            useDHCP = false;
+            defaultGateway = "192.168.1.2";
+            interfaces.eth1.ipv4.addresses = pkgs.lib.mkForce [
+              {
+                address = "192.168.1.2";
+                prefixLength = 24;
+              }
+            ];
+          };
+        };
+    };
+
+    testScript = # python
+      ''
+        with subtest("should start etcd"):
+            etcd.start()
+            etcd.wait_for_unit("etcd.service")
+
+        with subtest("should wait for etcdctl endpoint status to succeed"):
+            etcd.wait_until_succeeds("etcdctl endpoint status")
+
+        with subtest("should wait for etcdctl endpoint health to succeed"):
+            etcd.wait_until_succeeds("etcdctl endpoint health")
+
+        with subtest("should start ${rancherDistro}"):
+            server.start()
+            server.wait_for_unit("${serviceName}")
+
+        with subtest("should test if kubectl works"):
+            server.wait_until_succeeds("kubectl get node")
+
+        with subtest("should wait for service account to show up; takes a sec"):
+            server.wait_until_succeeds("kubectl get serviceaccount default")
+
+        with subtest("should create a sample secret object"):
+            server.succeed("kubectl create secret generic nixossecret --from-literal thesecret=abacadabra")
+
+        with subtest("should check if secret is correct"):
+            server.wait_until_succeeds("[[ $(kubectl get secrets nixossecret -o json | jq -r .data.thesecret | base64 -d) == abacadabra ]]")
+
+        with subtest("should have a secret in database"):
+            etcd.wait_until_succeeds("[[ $(etcdctl get /registry/secrets/default/nixossecret | head -c1 | wc -c) -ne 0 ]]")
+
+        with subtest("should delete the secret"):
+            server.succeed("kubectl delete secret nixossecret")
+
+        with subtest("should not have a secret in database"):
+            etcd.wait_until_fails("[[ $(etcdctl get /registry/secrets/default/nixossecret | head -c1 | wc -c) -ne 0 ]]")
+      '';
+
+    meta.maintainers = etcd.meta.maintainers ++ lib.teams.k3s.members;
+  }
+)
diff --git a/nixos/tests/rancher/kubelet-config.nix b/nixos/tests/rancher/kubelet-config.nix
new file mode 100644
index 000000000000..322d40e69108
--- /dev/null
+++ b/nixos/tests/rancher/kubelet-config.nix
@@ -0,0 +1,72 @@
+# A test that sets extra kubelet configuration and enables graceful node shutdown
+import ../make-test-python.nix (
+  {
+    pkgs,
+    lib,
+    rancherDistro,
+    rancherPackage,
+    serviceName,
+    disabledComponents,
+    ...
+  }:
+  let
+    nodeName = "test";
+    shutdownGracePeriod = "1m13s";
+    shutdownGracePeriodCriticalPods = "13s";
+    podsPerCore = 3;
+    memoryThrottlingFactor = 0.69;
+    containerLogMaxSize = "5Mi";
+  in
+  {
+    name = "${rancherPackage.name}-kubelet-config";
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [ pkgs.jq ];
+
+        # k3s uses enough resources the default vm fails.
+        virtualisation.memorySize = 1536;
+        virtualisation.diskSize = 4096;
+
+        services.${rancherDistro} = {
+          enable = true;
+          package = rancherPackage;
+          disable = disabledComponents;
+          inherit nodeName;
+          gracefulNodeShutdown = {
+            enable = true;
+            inherit shutdownGracePeriod shutdownGracePeriodCriticalPods;
+          };
+          extraKubeletConfig = {
+            inherit podsPerCore memoryThrottlingFactor containerLogMaxSize;
+          };
+        };
+      };
+
+    testScript = # python
+      ''
+        import json
+
+        start_all()
+        machine.wait_for_unit("${serviceName}")
+        # wait until the node is ready
+        machine.wait_until_succeeds(r"""kubectl get node ${nodeName} -ojson | jq -e '.status.conditions[] | select(.type == "Ready") | .status == "True"'""")
+        # test whether the kubelet registered an inhibitor lock
+        machine.succeed("systemd-inhibit --list --no-legend | grep \"kubelet.*${rancherDistro}-server.*shutdown\"")
+        # run kubectl proxy in the background, close stdout through redirection to not wait for the command to finish
+        machine.execute("kubectl proxy --address 127.0.0.1 --port=8001 >&2 &")
+        machine.wait_until_succeeds("nc -z 127.0.0.1 8001")
+        # get the kubeletconfig
+        kubelet_config=json.loads(machine.succeed("curl http://127.0.0.1:8001/api/v1/nodes/${nodeName}/proxy/configz | jq '.kubeletconfig'"))
+
+        with subtest("Kubelet config values are set correctly"):
+          t.assertEqual(kubelet_config["shutdownGracePeriod"], "${shutdownGracePeriod}")
+          t.assertEqual(kubelet_config["shutdownGracePeriodCriticalPods"], "${shutdownGracePeriodCriticalPods}")
+          t.assertEqual(kubelet_config["podsPerCore"], ${toString podsPerCore})
+          t.assertEqual(kubelet_config["memoryThrottlingFactor"], ${toString memoryThrottlingFactor})
+          t.assertEqual(kubelet_config["containerLogMaxSize"],"${containerLogMaxSize}")
+      '';
+
+    meta.maintainers = lib.teams.k3s.members;
+  }
+)
diff --git a/nixos/tests/rancher/multi-node.nix b/nixos/tests/rancher/multi-node.nix
new file mode 100644
index 000000000000..14671a7ae59c
--- /dev/null
+++ b/nixos/tests/rancher/multi-node.nix
@@ -0,0 +1,213 @@
+# A test that runs a multi-node rancher cluster and verifies pod networking works across nodes
+import ../make-test-python.nix (
+  {
+    pkgs,
+    lib,
+    rancherDistro,
+    rancherPackage,
+    serviceName,
+    disabledComponents,
+    ...
+  }:
+  let
+    imageEnv = pkgs.buildEnv {
+      name = "${rancherDistro}-pause-image-env";
+      paths = with pkgs; [
+        tini
+        bashInteractive
+        coreutils
+        socat
+      ];
+    };
+    pauseImage = pkgs.dockerTools.buildImage {
+      name = "test.local/pause";
+      tag = "local";
+      copyToRoot = imageEnv;
+      config.Entrypoint = [
+        "/bin/tini"
+        "--"
+        "/bin/sleep"
+        "inf"
+      ];
+    };
+    # A daemonset that responds 'server' on port 8000
+    networkTestDaemonset = pkgs.writeText "test.yml" ''
+      apiVersion: apps/v1
+      kind: DaemonSet
+      metadata:
+        name: test
+        labels:
+          name: test
+      spec:
+        selector:
+          matchLabels:
+            name: test
+        template:
+          metadata:
+            labels:
+              name: test
+          spec:
+            containers:
+            - name: test
+              image: test.local/pause:local
+              imagePullPolicy: Never
+              resources:
+                limits:
+                  memory: 20Mi
+              command: ["socat", "TCP4-LISTEN:8000,fork", "EXEC:echo server"]
+    '';
+    tokenFile = pkgs.writeText "token" "p@s$w0rd";
+  in
+  {
+    name = "${rancherPackage.name}-multi-node";
+
+    nodes = {
+      server =
+        {
+          nodes,
+          pkgs,
+          config,
+          ...
+        }:
+        {
+          environment.systemPackages = with pkgs; [
+            gzip
+            jq
+          ];
+          # k3s uses enough resources the default vm fails.
+          virtualisation.memorySize = 1536;
+          virtualisation.diskSize = 4096;
+
+          services.${rancherDistro} = {
+            inherit tokenFile;
+            enable = true;
+            role = "server";
+            package = rancherPackage;
+            images = [ pauseImage ];
+            clusterInit = true;
+            nodeIP = config.networking.primaryIPAddress;
+            disable = disabledComponents;
+            extraFlags = [
+              "--pause-image test.local/pause:local"
+              # The interface selection logic of flannel would normally use eth0, as the nixos
+              # testing driver sets a default route via dev eth0. However, in test setups we
+              # have to use eth1 for inter-node communication.
+              "--flannel-iface eth1"
+            ];
+          };
+          networking.firewall.allowedTCPPorts = [
+            2379
+            2380
+            6443
+          ];
+          networking.firewall.allowedUDPPorts = [ 8472 ];
+        };
+
+      server2 =
+        {
+          nodes,
+          pkgs,
+          config,
+          ...
+        }:
+        {
+          environment.systemPackages = with pkgs; [
+            gzip
+            jq
+          ];
+          virtualisation.memorySize = 1536;
+          virtualisation.diskSize = 4096;
+
+          services.${rancherDistro} = {
+            inherit tokenFile;
+            enable = true;
+            package = rancherPackage;
+            images = [ pauseImage ];
+            serverAddr = "https://${nodes.server.networking.primaryIPAddress}:6443";
+            clusterInit = false;
+            nodeIP = config.networking.primaryIPAddress;
+            disable = disabledComponents;
+            extraFlags = [
+              "--pause-image test.local/pause:local"
+              "--flannel-iface eth1"
+            ];
+          };
+          networking.firewall.allowedTCPPorts = [
+            2379
+            2380
+            6443
+          ];
+          networking.firewall.allowedUDPPorts = [ 8472 ];
+        };
+
+      agent =
+        {
+          nodes,
+          pkgs,
+          config,
+          ...
+        }:
+        {
+          virtualisation.memorySize = 1024;
+          virtualisation.diskSize = 2048;
+          services.${rancherDistro} = {
+            inherit tokenFile;
+            enable = true;
+            role = "agent";
+            package = rancherPackage;
+            images = [ pauseImage ];
+            serverAddr = "https://${nodes.server2.networking.primaryIPAddress}:6443";
+            nodeIP = config.networking.primaryIPAddress;
+            extraFlags = [
+              "--pause-image test.local/pause:local"
+              "--flannel-iface eth1"
+            ];
+          };
+          networking.firewall.allowedTCPPorts = [ 6443 ];
+          networking.firewall.allowedUDPPorts = [ 8472 ];
+        };
+    };
+
+    testScript = # python
+      ''
+        start_all()
+
+        machines = [server, server2, agent]
+        for m in machines:
+            m.wait_for_unit("${serviceName}")
+
+        # wait for the agent to show up
+        server.wait_until_succeeds("kubectl get node agent")
+        server.succeed("kubectl get node >&2")
+
+        ${lib.optionalString (rancherDistro == "k3s") ''
+          for m in machines:
+              m.succeed("k3s check-config")
+        ''}
+
+        server.succeed("kubectl cluster-info")
+        # Also wait for our service account to show up; it takes a sec
+        server.wait_until_succeeds("kubectl get serviceaccount default")
+
+        # Now create a pod on each node via a daemonset and verify they can talk to each other.
+        server.succeed("kubectl apply -f ${networkTestDaemonset}")
+        server.wait_until_succeeds(f'[ "$(kubectl get ds test -o json | jq .status.numberReady)" -eq {len(machines)} ]')
+
+        # Get pod IPs
+        pods = server.succeed("kubectl get po -o json | jq '.items[].metadata.name' -r").splitlines()
+        pod_ips = [server.succeed(f"kubectl get po {name} -o json | jq '.status.podIP' -cr").strip() for name in pods]
+
+        # Verify each server can ping each pod ip
+        for pod_ip in pod_ips:
+            server.succeed(f"ping -c 1 {pod_ip}")
+            server2.succeed(f"ping -c 1 {pod_ip}")
+            agent.succeed(f"ping -c 1 {pod_ip}")
+            # Verify the pods can talk to each other
+            for pod in pods:
+                resp = server.succeed(f"kubectl exec {pod} -- socat TCP:{pod_ip}:8000 -")
+                t.assertEqual(resp.strip(), "server")
+      '';
+
+    meta.maintainers = lib.teams.k3s.members;
+  }
+)
diff --git a/nixos/tests/rancher/single-node.nix b/nixos/tests/rancher/single-node.nix
new file mode 100644
index 000000000000..d894b951d798
--- /dev/null
+++ b/nixos/tests/rancher/single-node.nix
@@ -0,0 +1,117 @@
+# A test that runs a single node rancher cluster and verifies a pod can run
+import ../make-test-python.nix (
+  {
+    pkgs,
+    lib,
+    rancherDistro,
+    rancherPackage,
+    serviceName,
+    disabledComponents,
+    ...
+  }:
+  let
+    imageEnv = pkgs.buildEnv {
+      name = "${rancherDistro}-pause-image-env";
+      paths = with pkgs; [
+        tini
+        (lib.hiPrio coreutils)
+        busybox
+      ];
+    };
+    pauseImage = pkgs.dockerTools.streamLayeredImage {
+      name = "test.local/pause";
+      tag = "local";
+      contents = imageEnv;
+      config.Entrypoint = [
+        "/bin/tini"
+        "--"
+        "/bin/sleep"
+        "inf"
+      ];
+    };
+    testPodYaml = pkgs.writeText "test.yml" ''
+      apiVersion: v1
+      kind: Pod
+      metadata:
+        name: test
+      spec:
+        containers:
+        - name: test
+          image: test.local/pause:local
+          imagePullPolicy: Never
+          command: ["sh", "-c", "sleep inf"]
+    '';
+  in
+  {
+    name = "${rancherPackage.name}-single-node";
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = with pkgs; [
+          rancherPackage
+          gzip
+        ];
+
+        # k3s uses enough resources the default vm fails.
+        virtualisation.memorySize = 1536;
+        virtualisation.diskSize = 4096;
+
+        services.${rancherDistro} = {
+          enable = true;
+          role = "server";
+          package = rancherPackage;
+          disable = disabledComponents;
+          extraFlags = [
+            "--pause-image test.local/pause:local"
+          ];
+        };
+
+        users.users = {
+          noprivs = {
+            isNormalUser = true;
+            description = "Can't access ${rancherDistro} by default";
+            password = "*";
+          };
+        };
+      };
+
+    testScript = # python
+      ''
+        start_all()
+
+        machine.wait_for_unit("${serviceName}")
+        machine.succeed("kubectl cluster-info")
+        machine.fail("sudo -u noprivs kubectl cluster-info")
+        ${lib.optionalString (rancherDistro == "k3s") ''
+          machine.succeed("k3s check-config")
+        ''}
+        machine.succeed(
+            "${pauseImage} | ctr image import -"
+        )
+
+        # Also wait for our service account to show up; it takes a sec
+        machine.wait_until_succeeds("kubectl get serviceaccount default")
+        machine.succeed("kubectl apply -f ${testPodYaml}")
+        machine.succeed("kubectl wait --for 'condition=Ready' pod/test")
+        machine.succeed("kubectl delete -f ${testPodYaml}")
+
+        # regression test for #176445
+        machine.fail("journalctl -o cat -u ${serviceName}.service | grep 'ipset utility not found'")
+
+        with subtest("Run ${rancherDistro}-killall"):
+            # Call the killall script with a clean path to assert that
+            # all required commands are wrapped
+            output = machine.succeed("PATH= ${rancherPackage}/bin/${rancherDistro}-killall.sh 2>&1 | tee /dev/stderr")
+            t.assertNotIn("command not found", output, "killall script contains unknown command")
+
+            # Check that killall cleaned up properly
+            machine.fail("systemctl is-active ${serviceName}.service")
+            machine.fail("systemctl list-units | grep containerd")
+            machine.fail("ip link show | awk -F': ' '{print $2}' | grep -e flannel -e cni0")
+            machine.fail("ip netns show | grep cni-")
+      '';
+
+    meta.maintainers = lib.teams.k3s.members;
+  }
+)
diff --git a/pkgs/applications/networking/cluster/k3s/docs/ONBOARDING_MAINTAINER.md b/pkgs/applications/networking/cluster/k3s/docs/ONBOARDING_MAINTAINER.md
index 580c614bbee3..23eff54b0828 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/ONBOARDING_MAINTAINER.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/ONBOARDING_MAINTAINER.md
@@ -7,7 +7,7 @@ A K3s maintainer, maintains K3s's:
 - [documentation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/k3s/README.md)
 - [issues](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+k3s)
 - [pull requests](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%226.topic%3A+k3s%22)
-- [NixOS tests](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests/k3s)
+- [NixOS tests](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests/rancher)
 - [NixOS service module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/cluster/rancher)
 - [update script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/k3s/update-script.sh) (the process of updating)
 - updates (the act of updating) and [r-ryantm bot logs](https://r.ryantm.com/log/k3s/)
