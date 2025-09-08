From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/28] fix: tests with podman runner
Date: Mon, 08 Sep 2025 09:46:53 +0000
Message-ID: <441161.patch.44631a4ce2bf@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/44631a4ce2bf5de98e473e6f20f51184dc5e5a08
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitlab/runner.nix                 |  24 +-
 .../podman-executor/podman-executor.nix       | 394 ------------------
 .../runner/podman-executor/root/README.md     |  10 -
 .../root/etc/containers/containers.conf       |   2 -
 .../root/etc/containers/mounts.conf           |   2 -
 .../root/etc/containers/policy.json           |  12 -
 .../root/etc/containers/registries.conf       |  79 ----
 .../registries.conf.d/000-shortnames.conf     | 136 ------
 .../etc/containers/registries.d/default.yaml  |  27 --
 .../registry.access.redhat.com.yaml           |   3 -
 .../registries.d/registry.redhat.io.yaml      |   3 -
 .../root/etc/containers/storage.conf          | 177 --------
 .../podman-executor/scripts/prebuild.nix      |  84 ----
 .../scripts/recreate-nix-daemon-store.sh      |  42 --
 .../runner/podman-executor/virtualization.nix |  39 --
 .../gitlab/runner/podman-runner/default.nix   | 394 ++++++++++++++++++
 .../runner/podman-runner/root/README.md       |  10 +
 .../root/etc/containers/containers.conf       |   2 +
 .../root/etc/containers/mounts.conf           |   2 +
 .../root/etc/containers/policy.json           |  12 +
 .../root/etc/containers/registries.conf       |  79 ++++
 .../registries.conf.d/000-shortnames.conf     | 136 ++++++
 .../etc/containers/registries.d/default.yaml  |  27 ++
 .../registry.access.redhat.com.yaml           |   3 +
 .../registries.d/registry.redhat.io.yaml      |   3 +
 .../root/etc/containers/storage.conf          | 177 ++++++++
 .../runner/podman-runner/scripts/prebuild.nix |  84 ++++
 .../scripts/recreate-nix-daemon-store.sh      |  42 ++
 .../runner/podman-runner/virtualization.nix   |  39 ++
 nixos/tests/gitlab/runner/shell-executor.nix  |  12 -
 nixos/tests/gitlab/runner/shell-runner.nix    |  12 +
 31 files changed, 1038 insertions(+), 1030 deletions(-)
 delete mode 100644 nixos/tests/gitlab/runner/podman-executor/podman-executor.nix
 delete mode 100644 nixos/tests/gitlab/runner/podman-executor/root/README.md
 delete mode 100644 nixos/tests/gitlab/runner/podman-executor/root/etc/containers/containers.conf
 delete mode 100644 nixos/tests/gitlab/runner/podman-executor/root/etc/containers/mounts.conf
 delete mode 100644 nixos/tests/gitlab/runner/podman-executor/root/etc/containers/policy.json
 delete mode 100644 nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.conf
 delete mode 100644 nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.conf.d/000-shortnames.conf
 delete mode 100644 nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.d/default.yaml
 delete mode 100644 nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.d/registry.access.redhat.com.yaml
 delete mode 100644 nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.d/registry.redhat.io.yaml
 delete mode 100644 nixos/tests/gitlab/runner/podman-executor/root/etc/containers/storage.conf
 delete mode 100644 nixos/tests/gitlab/runner/podman-executor/scripts/prebuild.nix
 delete mode 100755 nixos/tests/gitlab/runner/podman-executor/scripts/recreate-nix-daemon-store.sh
 delete mode 100644 nixos/tests/gitlab/runner/podman-executor/virtualization.nix
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/default.nix
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/root/README.md
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/root/etc/containers/containers.conf
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/root/etc/containers/mounts.conf
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/root/etc/containers/policy.json
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.conf
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.conf.d/000-shortnames.conf
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.d/default.yaml
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.d/registry.access.redhat.com.yaml
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.d/registry.redhat.io.yaml
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/root/etc/containers/storage.conf
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix
 create mode 100755 nixos/tests/gitlab/runner/podman-runner/scripts/recreate-nix-daemon-store.sh
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/virtualization.nix
 delete mode 100644 nixos/tests/gitlab/runner/shell-executor.nix
 create mode 100644 nixos/tests/gitlab/runner/shell-runner.nix

diff --git a/nixos/tests/gitlab/runner.nix b/nixos/tests/gitlab/runner.nix
index 7c95c02ac382..4d920e016080 100644
--- a/nixos/tests/gitlab/runner.nix
+++ b/nixos/tests/gitlab/runner.nix
@@ -2,8 +2,8 @@
 # two machines `gitlab` and `gitlab-runner`:
 # - Create runners in the `gitlab` machine for all runners in `./runner`.
 # - Inject the runner tokens into the `gitlab-runner.service` (machine `gitlab-runner`)
-#   which runs all executors:
-#     - Shell Executor in `./runner/shell-executor`.
+#   which runs all runners:
+#     - Shell runner in `./runner/shell-runner`.
 # - Start the `gitlab-runner.service`.
 # - Check that all runners in `gitlab` are `active`.
 #
@@ -24,19 +24,19 @@ let
   runnerConfigs = {
     # The Gitlab runner where each job runs
     # on the host (not containerized and very insecure).
-    "shell" = {
-      desc = "Shell Executor (host NixOS shell, host Nix store)";
+    shell = {
+      desc = "Shell runner (host NixOS shell, host Nix store)";
       name = "shell";
       tokenFile = "${runnerTokenDir}/token-shell.env";
     };
 
-    # The Gitlab runner which uses the Docker executor (we use podman).
+    # The Gitlab runner which uses the Docker runner (we use podman).
     # Features:
     #  - Daemonizes the Nix store into a container.
     #  - All jobs run in an unprivileged container, e.g. with image
     #    (`local/nix`, `local/alpine`, `local/ubuntu`)
-    "podman" = {
-      desc = "Podman Executor (containers, shared containerized Nix store)";
+    podman = {
+      desc = "Podman runner (containers, shared containerized Nix store)";
       name = "podman";
       tokenFile = "${runnerTokenDir}/token-podman.env";
     };
@@ -53,7 +53,13 @@ in
       { ... }:
       {
         imports = [
-          (import ./runner/shell-executor.nix { inherit runnerConfigs; })
+          ../common/user-account.nix
+          (import ./runner/shell-runner.nix {
+            runnerConfig = runnerConfigs.shell;
+          })
+          (import ./runner/podman-runner {
+            runnerConfig = runnerConfigs.shell;
+          })
         ];
 
         # Define the Gitlab Runner.
@@ -156,7 +162,9 @@ in
       # Run all tests.
       test_connection()
       test_register_runner(name="shell", tokenFile="${runnerConfigs.shell.tokenFile}")
+      test_register_runner(name="podman", tokenFile="${runnerConfigs.podman.tokenFile}")
       restart_gitlab_runner_service()
       test_runner_registered(runnerConfigs["shell"])
+      test_runner_registered(runnerConfigs["podman"])
     '';
 }
diff --git a/nixos/tests/gitlab/runner/podman-executor/podman-executor.nix b/nixos/tests/gitlab/runner/podman-executor/podman-executor.nix
deleted file mode 100644
index 0e5b387ff347..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/podman-executor.nix
+++ /dev/null
@@ -1,394 +0,0 @@
-{ runnerConfig }:
-# Gitlab Runner Module
-#
-# This module will add a Gitlab-Runner
-# configured similar to https://wiki.nixos.org/wiki/Gitlab_runner
-# with a nix-daemon running in a podman container `nix-daemon-container`.
-#
-# - The volumes from the `nix-daemon-container` will get mounted to
-#   each job container which Gitlab starts, which gives them access
-#   to a commonly shared Nix store.
-#
-#   - The `/nix/store` inside the job container
-#     (either image `alpineImage` or `ubuntuImage` or `nixImage`)
-#     will be read-only and nix can only store stuff into this path by using the
-#     `NIX_DAEMON` env. variable which lets it communicate through the
-#     mounted daemon socket.
-#   - Since the `/nix/store` path of the job container is mounted over from the
-#     volume of `nix-daemon-container`, everything in that folder is lost.
-#     We make sure the shared `/nix/store` has all bootstrap tools and currently we also
-#     add these to the job images to make the symlinks in `/bin/...`
-#     (TODO: since we only need the symlinks -> that could be optimized maybe).
-#
-# - The `podman-daemon-socket` volume gets mounted to the job container
-#   enabling it to use `podman`.
-#   Note: The job container instance is not using the system `podman` running in NixOS.
-#   Its a dedicated podman service `podmanDaemonContainer`
-#   running as `--privileged`
-#   [non-rootless container](https://rootlesscontaine.rs/#what-are-rootless-containers-and-what-are-not).
-#   (TODO: This podman instance could be maybe run as rootless
-#   container under a user `ci` and a separated Gitlab Runner could
-#   run over this socket, effectively run only rootless containers.)
-#
-# - There is also a prebuild script which is started on every job.
-#   See `scripts/prebuild.nix` to setup some missing stuff.
-#
-# Debugging on the VM:
-# - You can use `journalclt -u gitlab-runner.service`.
-# - Also inside `~/custodian` (clone this repo there)
-#   you can run `cd tools/nix/vm && just vm::status`
-#   to get some information about the
-#   running stuff.
-# - You can clean all logs with `journalclt --vacuume-time=1s`
-# - Also you can run `btop` on the machine to inspect the performance.
-#
-# TODO: use `.execConfig` on `gitlab-runner.service` created
-#       to set `.execConfig.User = 'ci'`
-#       and see if we can start it with out requiring root.
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  fs = lib.fileset;
-
-  nixRepo = pkgs.fetchFromGitHub {
-    owner = "NixOS";
-    repo = "nix";
-    rev = "2.32.4";
-    hash = "sha256-7D4m+saJjbSFP5hOwpQq2FGR2rr+psQMTcyb1ZvtXsQ=";
-  };
-
-  # Either we use a Nix as the base image or Alpine.
-  imageNames = {
-    default = imageNames.alpine;
-
-    alpine = "local/alpine";
-    nix = "local/nix";
-    ubuntu = "local/ubuntu";
-
-    all = with imageNames; [
-      alpine
-      nixRepo
-      ubuntu
-    ];
-  };
-
-  noPruneLabels = {
-    no-prune = "true";
-  };
-
-  # This derivation will contain a folder `/etc`
-  # If its added to `contents` all files in the
-  # derivation will be symlinked in `/`.
-  auxRootFiles = fs.toSource {
-    root = ./root;
-    fileset = fs.gitTracked ./root/etc;
-  };
-
-  preBuildScript = pkgs.callPackage ./scripts/prebuild.nix { };
-
-  bootstrapPkgs = [
-    pkgs.just
-    pkgs.cachix
-    pkgs.nix
-    pkgs.cacert
-    (lib.hiPrio pkgs.coreutils)
-    pkgs.findutils
-    (lib.hiPrio pkgs.git)
-    pkgs.openssh
-    pkgs.bash
-
-    pkgs.podman # For nested containers.
-
-    preBuildScript
-  ];
-
-  toEnvList = envs: lib.mapAttrsToList (k: v: "${k}=${v}") envs;
-
-  # This is the Nix base image.
-  nixImageBase = pkgs.callPackage (import (nixRepo + "/docker.nix")) {
-    name = "local/nix-base";
-    tag = "latest";
-
-    bundleNixpkgs = false;
-    maxLayers = 2;
-
-    # You can add here a user with uid,gid,uname,gname etc.
-    # We are using root.
-
-    # The Nix store needs all packages which we have as content
-    # packages in the base images.
-    # The Nix store is mounted into the base image.
-    extraPkgs = bootstrapPkgs;
-
-    nixConf = {
-      cores = "0";
-      experimental-features = [
-        "nix-command"
-        "flakes"
-      ];
-    };
-  };
-
-  # This is the daemon image which provides the store
-  # as volumes.
-  nixDaemonImage = pkgs.dockerTools.buildLayeredImage {
-    fromImage = nixImageBase;
-    name = "local/nix-daemon";
-    tag = "latest";
-
-    contents = [ auxRootFiles ];
-
-    config = {
-      Volumes = {
-        "/nix/store" = { };
-        "/nix/var/nix/db" = { };
-        "/nix/var/nix/daemon-socket" = { };
-      };
-      Labels = noPruneLabels;
-    };
-    maxLayers = 5;
-  };
-
-  # This is the podman daemon image which enables
-  # a job image to use `podman` internally.
-  podmanDaemonImage =
-    let
-      # Update with:
-      # ```shell
-      # nix run "github:nixos/nixpkgs/nixos-unstable#nix-prefetch-docker" -- \
-      #    --image-name quay.io/podman/stable --image-tag v5.6.0
-      # ```
-      base = pkgs.dockerTools.pullImage {
-        imageName = "quay.io/podman/stable";
-        imageDigest = "sha256:7c9381b9af167cf2218831c3af3135856c99f488b543b78435c8f18e19ad739a";
-        hash = "sha256-pXXCu13fB/RN9qx8iLhE5Kko6glTrFrRhR7fo2OS7V0=";
-        finalImageName = "quay.io/podman/stable";
-        finalImageTag = "v5.6.0";
-      };
-    in
-    pkgs.dockerTools.buildLayeredImage {
-      fromImage = base;
-      name = "local/podman-daemon";
-      tag = "latest";
-
-      config = {
-        Labels = noPruneLabels;
-      };
-    };
-
-  jobImages = {
-    # The base image
-    nix = pkgs.dockerTools.buildLayeredImage {
-      fromImage = nixImageBase;
-      name = imageNames.nix;
-      tag = "latest";
-
-      # Stuff gets mounted into the container here.
-      contents = bootstrapPkgs ++ [ auxRootFiles ];
-
-      config = {
-        Labels = noPruneLabels;
-        Env = toEnvList envs.nix;
-      };
-      maxLayers = 4;
-    };
-
-    # This is the analog image to `local/nix` but alpine based.
-    alpine =
-      let
-        # Update with:
-        # ```shell
-        # nix run "github:nixos/nixpkgs/nixos-unstable#nix-prefetch-docker" -- --image-name alpine --image-tag latest
-        # ```
-        alpineBase = pkgs.dockerTools.pullImage {
-          imageName = "alpine";
-          imageDigest = "sha256:beefdbd8a1da6d2915566fde36db9db0b524eb737fc57cd1367effd16dc0d06d";
-          sha256 = "0gf7wbjp37zbni3pz8vdgq1mss6mz69wynms0gqhq7lsxfmg9xj9";
-          finalImageName = "alpine";
-          finalImageTag = "latest";
-        };
-      in
-      (pkgs.dockerTools.buildLayeredImage {
-        fromImage = alpineBase;
-        name = imageNames.alpine;
-        tag = "latest";
-
-        # We need these packages in the container, to create the symlinks in `/bin/...`.
-        # TODO: How to only keep the symlink and strip everything from /nix/store
-        # because it anyway gets overmounted.
-        contents = bootstrapPkgs ++ [ auxRootFiles ];
-
-        config = {
-          Labels = noPruneLabels;
-          Env = toEnvList envs.alpine;
-        };
-
-        # Only if `build buildLayeredImage`.
-        maxLayers = 15;
-      });
-
-    # This is the analog image to `local/nix` but ubuntu based.
-    ubuntu =
-      let
-        # Update with:
-        # ```shell
-        # nix run "github:nixos/nixpkgs/nixos-unstable#nix-prefetch-docker" -- \
-        #   --image-name ubuntu --image-tag latest
-        # ```
-        ubuntuBase = pkgs.dockerTools.pullImage {
-          imageName = "ubuntu";
-          imageDigest = "sha256:1e622c5f073b4f6bfad6632f2616c7f59ef256e96fe78bf6a595d1dc4376ac02";
-          hash = "sha256-aC8SgxdcMSaaU89YMr/uwE022Yqey2frmeZqr+L1xEU=";
-          finalImageName = "ubuntu";
-          finalImageTag = "latest";
-        };
-      in
-      (pkgs.dockerTools.buildLayeredImage {
-        fromImage = ubuntuBase;
-        name = imageNames.ubuntu;
-        tag = "latest";
-
-        # We need these packages in the container, to create the symlinks
-        # TODO: How to only keep the symlink and strip everything from /nix/store
-        # because it anyway gets overmounted.
-        contents = bootstrapPkgs ++ [ auxRootFiles ];
-
-        config = {
-          Labels = noPruneLabels;
-          Env = toEnvList envs.ubuntu;
-        };
-
-        # Only if `build buildLayeredImage`.
-        maxLayers = 15;
-      });
-  };
-
-  nixDaemonContainer = {
-    imageFile = nixDaemonImage;
-    image = "local/nix-daemon:latest";
-
-    # NOTE: These volumes overmount what is in the job images.
-    volumes = [
-      "nix-daemon-store:/nix/store"
-      "nix-daemon-db:/nix/var/nix/db"
-      "nix-daemon-socket:/nix/var/nix/daemon-socket"
-    ];
-    cmd = [
-      "nix"
-      "daemon"
-    ];
-  };
-
-  podmanDaemonContainer = {
-    imageFile = podmanDaemonImage;
-    image = "local/podman-daemon:latest";
-    volumes = [
-      "podman-daemon-socket:/run/podman"
-      "podman-cache:/var/lib/container"
-      # Shared images, currently not needed.
-      "podman-shared:/var/lib/shared:ro"
-    ];
-    privileged = true;
-    cmd = [
-      "podman"
-      "system"
-      "service"
-      "--time=0"
-      "unix:///run/podman/podman.sock"
-      "--log-level"
-      "info"
-    ];
-  };
-
-  # Environment variables for all job containers.
-  envs = rec {
-    daemons = {
-      # Access to the nix daemon.
-      NIX_REMOTE = "daemon";
-      # Access to podman.
-      CONTAINER_HOST = "unix:///run/podman/podman.sock";
-    };
-
-    nix = daemons // {
-      IMAGE_OS_DIST = "nixos";
-    };
-
-    alpine = daemons // {
-      IMAGE_OS_DIST = "alpine";
-
-      USER = "root";
-      PATH = "/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/bin:/sbin:/usr/bin:/usr/sbin";
-      SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
-      NIX_SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
-    };
-
-    ubuntu = alpine // {
-      IMAGE_OS_DIST = "ubuntu";
-    };
-  };
-
-  registrationFlags = [
-    "--docker-volumes"
-    "gitlab-runner-scratch:/scratch"
-
-    "--docker-volumes"
-    "podman-daemon-socket:/run/podman"
-
-    "--docker-volumes-from"
-    "nix-daemon-container:ro"
-
-    "--docker-pull-policy"
-    "if-not-present"
-
-    "--docker-allowed-pull-policies"
-    "if-not-present"
-
-    "--docker-host"
-    "unix:///var/run/podman/podman.sock"
-
-    "--docker-network-mode"
-    "host"
-  ];
-
-in
-{
-
-  virtualisation.oci-containers = {
-    backend = "podman";
-
-    containers = {
-      nix-daemon-container = nixDaemonContainer;
-      podman-daemon-container = podmanDaemonContainer;
-    }
-    //
-      # Workaround to add the job images to the registry.
-      (lib.concatMapAttrs (name: image: {
-        "container-${name}" = {
-          imageFile = jobImages.${name};
-          image = "${imageNames.${name}}:latest";
-          cmd = [ "true" ];
-        };
-      }) jobImages);
-  };
-
-  # Define the Gitlab Runner.
-  services.gitlab-runner.services.podman-runner = {
-    description = runnerConfig.desc;
-
-    inherit registrationFlags;
-
-    authenticationTokenConfigFile = config.age.secrets.gitlab-runner-token-config.path;
-
-    executor = "docker";
-    dockerImage = imageNames.default;
-    dockerAllowedImages = [ ];
-    dockerPrivileged = false;
-    requestConcurrency = 4;
-
-    preBuildScript = "${preBuildScript}/bin/gitlab-runner-pre-build-script";
-  };
-}
diff --git a/nixos/tests/gitlab/runner/podman-executor/root/README.md b/nixos/tests/gitlab/runner/podman-executor/root/README.md
deleted file mode 100644
index 9a844d036432..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/root/README.md
+++ /dev/null
@@ -1,10 +0,0 @@
-# Content
-
-These are some files which are copied to the image in the runner needed for
-`buildah` (`podman`).
-
-## Reference
-
-```shell
-just update-root-files
-```
diff --git a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/containers.conf b/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/containers.conf
deleted file mode 100644
index 0bf45cd2a1a1..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/containers.conf
+++ /dev/null
@@ -1,2 +0,0 @@
-[engine]
-cgroup_manager = "cgroupfs"
diff --git a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/mounts.conf b/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/mounts.conf
deleted file mode 100644
index b54e7222210b..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/mounts.conf
+++ /dev/null
@@ -1,2 +0,0 @@
-/run/secrets/etc-pki-entitlement:/run/secrets/etc-pki-entitlement
-/run/secrets/rhsm:/run/secrets/rhsm
diff --git a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/policy.json b/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/policy.json
deleted file mode 100644
index 4724dd816814..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/policy.json
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  "default": [
-    {
-      "type": "insecureAcceptAnything"
-    }
-  ],
-  "transports": {
-    "docker-daemon": {
-      "": [{ "type": "insecureAcceptAnything" }]
-    }
-  }
-}
diff --git a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.conf b/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.conf
deleted file mode 100644
index bfe0335521df..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.conf
+++ /dev/null
@@ -1,79 +0,0 @@
-# For more information on this configuration file, see containers-registries.conf(5).
-#
-# NOTE: RISK OF USING UNQUALIFIED IMAGE NAMES
-# We recommend always using fully qualified image names including the registry
-# server (full dns name), namespace, image name, and tag
-# (e.g., registry.redhat.io/ubi8/ubi:latest). Pulling by digest (i.e.,
-# quay.io/repository/name@digest) further eliminates the ambiguity of tags.
-# When using short names, there is always an inherent risk that the image being
-# pulled could be spoofed. For example, a user wants to pull an image named
-# `foobar` from a registry and expects it to come from myregistry.com. If
-# myregistry.com is not first in the search list, an attacker could place a
-# different `foobar` image at a registry earlier in the search list. The user
-# would accidentally pull and run the attacker's image and code rather than the
-# intended content. We recommend only adding registries which are completely
-# trusted (i.e., registries which don't allow unknown or anonymous users to
-# create accounts with arbitrary names). This will prevent an image from being
-# spoofed, squatted or otherwise made insecure.  If it is necessary to use one
-# of these registries, it should be added at the end of the list.
-#
-# # An array of host[:port] registries to try when pulling an unqualified image, in order.
-# unqualified-search-registries = ["example.com"]
-unqualified-search-registries = ["registry.fedoraproject.org", "registry.access.redhat.com", "docker.io"]
-#
-# [[registry]]
-# # The "prefix" field is used to choose the relevant [[registry]] TOML table;
-# # (only) the TOML table with the longest match for the input image name
-# # (taking into account namespace/repo/tag/digest separators) is used.
-# #
-# # The prefix can also be of the form: *.example.com for wildcard subdomain
-# # matching.
-# #
-# # If the prefix field is missing, it defaults to be the same as the "location" field.
-# prefix = "example.com/foo"
-#
-# # If true, unencrypted HTTP as well as TLS connections with untrusted
-# # certificates are allowed.
-# insecure = false
-#
-# # If true, pulling images with matching names is forbidden.
-# blocked = false
-#
-# # The physical location of the "prefix"-rooted namespace.
-# #
-# # By default, this is equal to "prefix" (in which case "prefix" can be omitted
-# # and the [[registry]] TOML table can only specify "location").
-# #
-# # Example: Given
-# #   prefix = "example.com/foo"
-# #   location = "internal-registry-for-example.com/bar"
-# # requests for the image example.com/foo/myimage:latest will actually work with the
-# # internal-registry-for-example.com/bar/myimage:latest image.
-#
-# # The location can be empty if prefix is in a
-# # wildcarded format: "*.example.com". In this case, the input reference will
-# # be used as-is without any rewrite.
-# location = internal-registry-for-example.com/bar"
-#
-# # (Possibly-partial) mirrors for the "prefix"-rooted namespace.
-# #
-# # The mirrors are attempted in the specified order; the first one that can be
-# # contacted and contains the image will be used (and if none of the mirrors contains the image,
-# # the primary location specified by the "registry.location" field, or using the unmodified
-# # user-specified reference, is tried last).
-# #
-# # Each TOML table in the "mirror" array can contain the following fields, with the same semantics
-# # as if specified in the [[registry]] TOML table directly:
-# # - location
-# # - insecure
-# [[registry.mirror]]
-# location = "example-mirror-0.local/mirror-for-foo"
-# [[registry.mirror]]
-# location = "example-mirror-1.local/mirrors/foo"
-# insecure = true
-# # Given the above, a pull of example.com/foo/image:latest will try:
-# # 1. example-mirror-0.local/mirror-for-foo/image:latest
-# # 2. example-mirror-1.local/mirrors/foo/image:latest
-# # 3. internal-registry-for-example.com/bar/image:latest
-# # in order, and use the first one that exists.
-short-name-mode = "enforcing"
diff --git a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.conf.d/000-shortnames.conf b/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.conf.d/000-shortnames.conf
deleted file mode 100644
index 45fbe17958da..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.conf.d/000-shortnames.conf
+++ /dev/null
@@ -1,136 +0,0 @@
-[aliases]
-  # almalinux
-  "almalinux" = "docker.io/library/almalinux"
-  "almalinux-minimal" = "docker.io/library/almalinux-minimal"
-  # Amazon Linux
-  "amazonlinux" = "public.ecr.aws/amazonlinux/amazonlinux"
-  # Arch Linux
-  "archlinux" = "docker.io/library/archlinux"
-  # centos
-  "centos" = "quay.io/centos/centos"
-  # containers
-  "skopeo" = "quay.io/skopeo/stable"
-  "buildah" = "quay.io/buildah/stable"
-  "podman" = "quay.io/podman/stable"
-  "hello" = "quay.io/podman/hello"
-  "hello-world" = "quay.io/podman/hello"
-  # docker
-  "alpine" = "docker.io/library/alpine"
-  "docker" = "docker.io/library/docker"
-  "registry" = "docker.io/library/registry"
-  "swarm" = "docker.io/library/swarm"
-  # Fedora
-  "fedora-bootc" = "registry.fedoraproject.org/fedora-bootc"
-  "fedora-minimal" = "registry.fedoraproject.org/fedora-minimal"
-  "fedora" = "registry.fedoraproject.org/fedora"
-  # Gentoo
-  "gentoo" = "docker.io/gentoo/stage3"
-  # openSUSE
-  "opensuse/tumbleweed" = "registry.opensuse.org/opensuse/tumbleweed"
-  "opensuse/tumbleweed-dnf" = "registry.opensuse.org/opensuse/tumbleweed-dnf"
-  "opensuse/tumbleweed-microdnf" = "registry.opensuse.org/opensuse/tumbleweed-microdnf"
-  "opensuse/leap" = "registry.opensuse.org/opensuse/leap"
-  "opensuse/busybox" = "registry.opensuse.org/opensuse/busybox"
-  "tumbleweed" = "registry.opensuse.org/opensuse/tumbleweed"
-  "tumbleweed-dnf" = "registry.opensuse.org/opensuse/tumbleweed-dnf"
-  "tumbleweed-microdnf" = "registry.opensuse.org/opensuse/tumbleweed-microdnf"
-  "leap" = "registry.opensuse.org/opensuse/leap"
-  "leap-dnf" = "registry.opensuse.org/opensuse/leap-dnf"
-  "leap-microdnf" = "registry.opensuse.org/opensuse/leap-microdnf"
-  "tw-busybox" = "registry.opensuse.org/opensuse/busybox"
-  # SUSE
-  "suse/sle15" = "registry.suse.com/suse/sle15"
-  "suse/sles12sp5" = "registry.suse.com/suse/sles12sp5"
-  "suse/sles12sp4" = "registry.suse.com/suse/sles12sp4"
-  "suse/sles12sp3" = "registry.suse.com/suse/sles12sp3"
-  "sle15" = "registry.suse.com/suse/sle15"
-  "sles12sp5" = "registry.suse.com/suse/sles12sp5"
-  "sles12sp4" = "registry.suse.com/suse/sles12sp4"
-  "sles12sp3" = "registry.suse.com/suse/sles12sp3"
-  "bci/bci-base" = "registry.suse.com/bci/bci-base"
-  "bci/bci-micro" = "registry.suse.com/bci/bci-micro"
-  "bci/bci-minimal" = "registry.suse.com/bci/bci-minimal"
-  "bci/bci-busybox" = "registry.suse.com/bci/bci-busybox"
-  # Red Hat Enterprise Linux
-  "rhel" = "registry.access.redhat.com/rhel"
-  "rhel6" = "registry.access.redhat.com/rhel6"
-  "rhel7" = "registry.access.redhat.com/rhel7"
-  "rhel7.9" = "registry.access.redhat.com/rhel7.9"
-  "rhel-atomic" = "registry.access.redhat.com/rhel-atomic"
-  "rhel9-bootc" = "registry.redhat.io/rhel9/rhel-bootc"
-  "rhel-minimal" = "registry.access.redhat.com/rhel-minimal"
-  "rhel-init" = "registry.access.redhat.com/rhel-init"
-  "rhel7-atomic" = "registry.access.redhat.com/rhel7-atomic"
-  "rhel7-minimal" = "registry.access.redhat.com/rhel7-minimal"
-  "rhel7-init" = "registry.access.redhat.com/rhel7-init"
-  "rhel7/rhel" = "registry.access.redhat.com/rhel7/rhel"
-  "rhel7/rhel-atomic" = "registry.access.redhat.com/rhel7/rhel7/rhel-atomic"
-  "ubi7/ubi" = "registry.access.redhat.com/ubi7/ubi"
-  "ubi7/ubi-minimal" = "registry.access.redhat.com/ubi7-minimal"
-  "ubi7/ubi-init" = "registry.access.redhat.com/ubi7-init"
-  "ubi7" = "registry.access.redhat.com/ubi7"
-  "ubi7-init" = "registry.access.redhat.com/ubi7-init"
-  "ubi7-minimal" = "registry.access.redhat.com/ubi7-minimal"
-  "rhel8" = "registry.access.redhat.com/ubi8"
-  "rhel8-init" = "registry.access.redhat.com/ubi8-init"
-  "rhel8-minimal" = "registry.access.redhat.com/ubi8-minimal"
-  "rhel8-micro" = "registry.access.redhat.com/ubi8-micro"
-  "ubi8" = "registry.access.redhat.com/ubi8"
-  "ubi8-minimal" = "registry.access.redhat.com/ubi8-minimal"
-  "ubi8-init" = "registry.access.redhat.com/ubi8-init"
-  "ubi8-micro" = "registry.access.redhat.com/ubi8-micro"
-  "ubi8/ubi" = "registry.access.redhat.com/ubi8/ubi"
-  "ubi8/ubi-minimal" = "registry.access.redhat.com/ubi8-minimal"
-  "ubi8/ubi-init" = "registry.access.redhat.com/ubi8-init"
-  "ubi8/ubi-micro" = "registry.access.redhat.com/ubi8-micro"
-  "ubi8/podman" = "registry.access.redhat.com/ubi8/podman"
-  "ubi8/buildah" = "registry.access.redhat.com/ubi8/buildah"
-  "ubi8/skopeo" = "registry.access.redhat.com/ubi8/skopeo"
-  "rhel9" = "registry.access.redhat.com/ubi9"
-  "rhel9-init" = "registry.access.redhat.com/ubi9-init"
-  "rhel9-minimal" = "registry.access.redhat.com/ubi9-minimal"
-  "rhel9-micro" = "registry.access.redhat.com/ubi9-micro"
-  "ubi9" = "registry.access.redhat.com/ubi9"
-  "ubi9-minimal" = "registry.access.redhat.com/ubi9-minimal"
-  "ubi9-init" = "registry.access.redhat.com/ubi9-init"
-  "ubi9-micro" = "registry.access.redhat.com/ubi9-micro"
-  "ubi9/ubi" = "registry.access.redhat.com/ubi9/ubi"
-  "ubi9/ubi-minimal" = "registry.access.redhat.com/ubi9-minimal"
-  "ubi9/ubi-init" = "registry.access.redhat.com/ubi9-init"
-  "ubi9/ubi-micro" = "registry.access.redhat.com/ubi9-micro"
-  "ubi9/podman" = "registry.access.redhat.com/ubi9/podman"
-  "ubi9/buildah" = "registry.access.redhat.com/ubi9/buildah"
-  "ubi9/skopeo" = "registry.access.redhat.com/ubi9/skopeo"
-  # Rocky Linux
-  "rockylinux" = "docker.io/library/rockylinux"
-  # Debian
-  "debian" = "docker.io/library/debian"
-  # Kali Linux
-  "kali-bleeding-edge" = "docker.io/kalilinux/kali-bleeding-edge"
-  "kali-dev" = "docker.io/kalilinux/kali-dev"
-  "kali-experimental" = "docker.io/kalilinux/kali-experimental"
-  "kali-last-release" = "docker.io/kalilinux/kali-last-release"
-  "kali-rolling" = "docker.io/kalilinux/kali-rolling"
-  # Ubuntu
-  "ubuntu" = "docker.io/library/ubuntu"
-  # Oracle Linux
-  "oraclelinux" = "container-registry.oracle.com/os/oraclelinux"
-  # busybox
-  "busybox" = "docker.io/library/busybox"
-  # php
-  "php" = "docker.io/library/php"
-  # python
-  "python" = "docker.io/library/python"
-  # rust
-  "rust" = "docker.io/library/rust"
-  # node
-  "node" = "docker.io/library/node"
-  # Grafana Labs
-  "grafana/agent" = "docker.io/grafana/agent"
-  "grafana/grafana" = "docker.io/grafana/grafana"
-  "grafana/k6" = "docker.io/grafana/k6"
-  "grafana/loki" = "docker.io/grafana/loki"
-  "grafana/mimir" = "docker.io/grafana/mimir"
-  "grafana/oncall" = "docker.io/grafana/oncall"
-  "grafana/pyroscope" = "docker.io/grafana/pyroscope"
-  "grafana/tempo" = "docker.io/grafana/tempo"
diff --git a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.d/default.yaml b/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.d/default.yaml
deleted file mode 100644
index 9e892d760b21..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.d/default.yaml
+++ /dev/null
@@ -1,27 +0,0 @@
-# This is a default registries.d configuration file.  You may
-# add to this file or create additional files in registries.d/.
-#
-# lookaside: for reading/writing simple signing signatures
-# lookaside-staging: for writing simple signing signatures, preferred over lookaside
-#
-# lookaside and lookaside-staging take a value of the following:
-#   lookaside:  {schema}://location
-#
-# For reading signatures, schema may be http, https, or file.
-# For writing signatures, schema may only be file.
-
-# The default locations are built-in, for both reading and writing:
-# /var/lib/containers/sigstore for root, or
-# ~/.local/share/containers/sigstore for non-root users.
-default-docker:
-#  lookaside: https://…
-#  lookaside-staging: file:///…
-
-# The 'docker' indicator here is the start of the configuration
-# for docker registries.
-#
-# docker:
-#
-#   privateregistry.com:
-#    lookaside: https://privateregistry.com/sigstore/
-#    lookaside-staging: /mnt/nfs/privateregistry/sigstore
diff --git a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.d/registry.access.redhat.com.yaml b/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.d/registry.access.redhat.com.yaml
deleted file mode 100644
index 45018d5830a7..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.d/registry.access.redhat.com.yaml
+++ /dev/null
@@ -1,3 +0,0 @@
-docker:
-  registry.access.redhat.com:
-    lookaside: https://access.redhat.com/webassets/docker/content/sigstore
diff --git a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.d/registry.redhat.io.yaml b/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.d/registry.redhat.io.yaml
deleted file mode 100644
index ba1769320ce7..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/registries.d/registry.redhat.io.yaml
+++ /dev/null
@@ -1,3 +0,0 @@
-docker:
-  registry.redhat.io:
-    lookaside: https://registry.redhat.io/containers/sigstore
diff --git a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/storage.conf b/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/storage.conf
deleted file mode 100644
index 99a4ac7b1783..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/root/etc/containers/storage.conf
+++ /dev/null
@@ -1,177 +0,0 @@
-# This file is the configuration file for all tools
-# that use the containers/storage library. The storage.conf file
-# overrides all other storage.conf files. Container engines using the
-# container/storage library do not inherit fields from other storage.conf
-# files.
-#
-#  Note: The storage.conf file overrides other storage.conf files based on this precedence:
-#      /usr/containers/storage.conf
-#      /etc/containers/storage.conf
-#      $HOME/.config/containers/storage.conf
-#      $XDG_CONFIG_HOME/containers/storage.conf (If XDG_CONFIG_HOME is set)
-# See man 5 containers-storage.conf for more information
-# The "container storage" table contains all of the server options.
-[storage]
-
-# Default Storage Driver, Must be set for proper operation.
-driver = "overlay"
-
-# Temporary storage location
-runroot = "/run/containers/storage"
-
-# Primary Read/Write location of container storage
-# When changing the graphroot location on an SELINUX system, you must
-# ensure  the labeling matches the default locations labels with the
-# following commands:
-# semanage fcontext -a -e /var/lib/containers/storage /NEWSTORAGEPATH
-# restorecon -R -v /NEWSTORAGEPATH
-graphroot = "/var/lib/containers/storage"
-
-# Optional alternate location of image store if a location separate from the
-# container store is required. If set, it must be different than graphroot.
-# imagestore = ""
-
-
-# Storage path for rootless users
-#
-# rootless_storage_path = "$HOME/.local/share/containers/storage"
-
-# Transient store mode makes all container metadata be saved in temporary storage
-# (i.e. runroot above). This is faster, but doesn't persist across reboots.
-# Additional garbage collection must also be performed at boot-time, so this
-# option should remain disabled in most configurations.
-# transient_store = true
-
-[storage.options]
-# Storage options to be passed to underlying storage drivers
-
-# AdditionalImageStores is used to pass paths to additional Read/Only image stores
-# Must be comma separated list.
-additionalimagestores = [
-"/var/lib/shared",
-"/usr/lib/containers/storage",
-]
-
-# Allows specification of how storage is populated when pulling images. This
-# option can speed the pulling process of images compressed with format
-# zstd:chunked. Containers/storage looks for files within images that are being
-# pulled from a container registry that were previously pulled to the host.  It
-# can copy or create a hard link to the existing file when it finds them,
-# eliminating the need to pull them from the container registry. These options
-# can deduplicate pulling of content, disk storage of content and can allow the
-# kernel to use less memory when running containers.
-
-# containers/storage supports four keys
-#   * enable_partial_images="true" | "false"
-#     Tells containers/storage to look for files previously pulled in storage
-#     rather then always pulling them from the container registry.
-#   * use_hard_links = "false" | "true"
-#     Tells containers/storage to use hard links rather then create new files in
-#     the image, if an identical file already existed in storage.
-#   * ostree_repos = ""
-#     Tells containers/storage where an ostree repository exists that might have
-#     previously pulled content which can be used when attempting to avoid
-#     pulling content from the container registry
-#   * convert_images = "false" | "true"
-#     If set to true, containers/storage will convert images to a
-#     format compatible with partial pulls in order to take advantage
-#     of local deduplication and hard linking.  It is an expensive
-#     operation so it is not enabled by default.
-pull_options = {enable_partial_images = "true", use_hard_links = "false", ostree_repos=""}
-
-# Remap-UIDs/GIDs is the mapping from UIDs/GIDs as they should appear inside of
-# a container, to the UIDs/GIDs as they should appear outside of the container,
-# and the length of the range of UIDs/GIDs.  Additional mapped sets can be
-# listed and will be heeded by libraries, but there are limits to the number of
-# mappings which the kernel will allow when you later attempt to run a
-# container.
-#
-# remap-uids = "0:1668442479:65536"
-# remap-gids = "0:1668442479:65536"
-
-# Remap-User/Group is a user name which can be used to look up one or more UID/GID
-# ranges in the /etc/subuid or /etc/subgid file.  Mappings are set up starting
-# with an in-container ID of 0 and then a host-level ID taken from the lowest
-# range that matches the specified name, and using the length of that range.
-# Additional ranges are then assigned, using the ranges which specify the
-# lowest host-level IDs first, to the lowest not-yet-mapped in-container ID,
-# until all of the entries have been used for maps. This setting overrides the
-# Remap-UIDs/GIDs setting.
-#
-# remap-user = "containers"
-# remap-group = "containers"
-
-# Root-auto-userns-user is a user name which can be used to look up one or more UID/GID
-# ranges in the /etc/subuid and /etc/subgid file.  These ranges will be partitioned
-# to containers configured to create automatically a user namespace.  Containers
-# configured to automatically create a user namespace can still overlap with containers
-# having an explicit mapping set.
-# This setting is ignored when running as rootless.
-# root-auto-userns-user = "storage"
-#
-# Auto-userns-min-size is the minimum size for a user namespace created automatically.
-# auto-userns-min-size=1024
-#
-# Auto-userns-max-size is the maximum size for a user namespace created automatically.
-# auto-userns-max-size=65536
-
-[storage.options.overlay]
-# ignore_chown_errors can be set to allow a non privileged user running with
-# a single UID within a user namespace to run containers. The user can pull
-# and use any image even those with multiple uids.  Note multiple UIDs will be
-# squashed down to the default uid in the container.  These images will have no
-# separation between the users in the container. Only supported for the overlay
-# and vfs drivers.
-#ignore_chown_errors = "false"
-
-# Inodes is used to set a maximum inodes of the container image.
-# inodes = ""
-
-# Path to an helper program to use for mounting the file system instead of mounting it
-# directly.
-mount_program = "/usr/bin/fuse-overlayfs"
-
-# mountopt specifies comma separated list of extra mount options
-mountopt = "nodev,fsync=0"
-
-# Set to skip a PRIVATE bind mount on the storage home directory.
-# skip_mount_home = "false"
-
-# Set to use composefs to mount data layers with overlay.
-# use_composefs = "false"
-
-# Size is used to set a maximum size of the container image.
-# size = ""
-
-# ForceMask specifies the permissions mask that is used for new files and
-# directories.
-#
-# The values "shared" and "private" are accepted.
-# Octal permission masks are also accepted.
-#
-#  "": No value specified.
-#     All files/directories, get set with the permissions identified within the
-#     image.
-#  "private": it is equivalent to 0700.
-#     All files/directories get set with 0700 permissions.  The owner has rwx
-#     access to the files. No other users on the system can access the files.
-#     This setting could be used with networked based homedirs.
-#  "shared": it is equivalent to 0755.
-#     The owner has rwx access to the files and everyone else can read, access
-#     and execute them. This setting is useful for sharing containers storage
-#     with other users.  For instance have a storage owned by root but shared
-#     to rootless users as an additional store.
-#     NOTE:  All files within the image are made readable and executable by any
-#     user on the system. Even /etc/shadow within your image is now readable by
-#     any user.
-#
-#   OCTAL: Users can experiment with other OCTAL Permissions.
-#
-#  Note: The force_mask Flag is an experimental feature, it could change in the
-#  future.  When "force_mask" is set the original permission mask is stored in
-#  the "user.containers.override_stat" xattr and the "mount_program" option must
-#  be specified. Mount programs like "/usr/bin/fuse-overlayfs" present the
-#  extended attribute permissions to processes within containers rather than the
-#  "force_mask"  permissions.
-#
-# force_mask = ""
diff --git a/nixos/tests/gitlab/runner/podman-executor/scripts/prebuild.nix b/nixos/tests/gitlab/runner/podman-executor/scripts/prebuild.nix
deleted file mode 100644
index e5cc500b8426..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/scripts/prebuild.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{ writeShellScriptBin, nix }:
-writeShellScriptBin "gitlab-runner-pre-build-script"
-  # bash
-  ''
-    set -e
-    set -u
-
-    function section_start() {
-        local name="$1"
-        shift
-        echo -e "\e[0Ksection_start:$(date +%s):$name[collapsed=true]\r\e[0K$*"
-    }
-
-    function section_end() {
-        local name="$1"
-        echo -e "\e[0Ksection_end:$(date +%s):$name\r\e[0K"
-    }
-
-    function setup_nixos() {
-        # We need to allow modification of nix config for cachix as
-        # otherwise it is link to the read only file in the store.
-        cp --remove-destination \
-            "$(readlink -f /etc/nix/nix.conf)" /etc/nix/nix.conf
-
-        # shellcheck disable=SC1091
-        . "${nix}/etc/profile.d/nix-daemon.sh"
-    }
-
-    function setup_non_nixos() {
-        # shellcheck disable=SC2174
-        {
-            echo "Set missing '/nix/var' directories."
-            mkdir -p -m 0755 /nix/var/log/nix/drvs
-            mkdir -p -m 0755 /nix/var/nix/gcroots
-            mkdir -p -m 0755 /nix/var/nix/profiles
-            mkdir -p -m 0755 /nix/var/nix/temproots
-            mkdir -p -m 0755 /nix/var/nix/userpool
-            mkdir -p -m 1777 /nix/var/nix/gcroots/per-user
-            mkdir -p -m 1777 /nix/var/nix/profiles/per-user
-            mkdir -p -m 0755 /nix/var/nix/profiles/per-user/root
-
-            echo "Set missing '~/.nix-defexpr'."
-            mkdir -p -m 0700 ~/.nix-defexpr
-        }
-
-        echo "Source 'nix-daemon.sh'."
-        # shellcheck disable=SC1091
-        . "${nix}/etc/profile.d/nix-daemon.sh"
-
-        echo "Set nix experimental features."
-        mkdir -p ~/.config/nix
-        touch ~/.config/nix/nix.conf
-        echo "experimental-features = nix-command flakes" >>~/.config/nix/nix.conf
-    }
-
-    function setup_pipeline_scratch_dir() {
-        scratch_dir="/scratch/$CI_PIPELINE_ID"
-
-        echo "Create scrtach directory for pipeline: $scratch_dir"
-        mkdir -p "$scratch_dir" || {
-            echo "Could not create scratch dir '$scratch_dir'." >&2
-            exit 1
-        }
-
-        export CI_CUSTODIAN_SCRATCH_DIR="$scratch_dir"
-    }
-
-    function main() {
-        if [ "$IMAGE_OS_DIST" = "ubuntu" ] || [ "$IMAGE_OS_DIST" = "alpine" ]; then
-            setup_non_nixos
-        elif [ "$IMAGE_OS_DIST" = "nixos" ]; then
-            setup_nixos
-        else
-            echo "OS not implemented."
-            exit 1
-        fi
-
-        setup_pipeline_scratch_dir
-    }
-
-    section_start gitlab-runner-prebuild "Gitlab-Runner PreBuild Script"
-    main "$@"
-    section_end gitlab-runner-prebuild
-  ''
diff --git a/nixos/tests/gitlab/runner/podman-executor/scripts/recreate-nix-daemon-store.sh b/nixos/tests/gitlab/runner/podman-executor/scripts/recreate-nix-daemon-store.sh
deleted file mode 100755
index 8765396935eb..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/scripts/recreate-nix-daemon-store.sh
+++ /dev/null
@@ -1,42 +0,0 @@
-#!/usr/bin/env bash
-set -eu
-
-[ "$(hostname)" = "vm-gitlab-runner" ] || {
-    echo "error: you do not seem to be logged in on the vm."
-    exit 1
-}
-
-NIX_STORE_VOLUME_ID=$(podman container inspect -f "{{ json .Mounts }}" nix-daemon-container |
-    jq -r '.[] | select(.Type == "volume" and .Destination == "/nix/store") | .Name')
-
-NIX_DB_VOLUME_ID=$(podman container inspect -f "{{ json .Mounts }}" nix-daemon-container |
-    jq -r '.[] | select(.Type == "volume" and .Destination == "/nix/var/nix/db") | .Name')
-
-[ -n "$NIX_STORE_VOLUME_ID" ] || {
-    echo "Could not determine podman volume with nix store in 'nix-daemon-container'." >&2
-    exit 1
-}
-
-echo "NIX_STORE_VOLUME_ID: $NIX_STORE_VOLUME_ID"
-echo "NIX_DB_VOLUME_ID: $NIX_DB_VOLUME_ID"
-
-if [ "${1:-}" = "--force" ]; then
-    just podman-remove-containers
-fi
-echo "Stopping gitlab runner ..."
-systemctl stop gitlab-runner.service
-
-echo "Remove podman-nix-daemon-container..."
-systemctl stop podman-nix-daemon-container.service
-podman container stop nix-daemon-container || true
-
-echo "Delete nix-daemon-store and nix-daemon-db..."
-podman volume rm --force "$NIX_STORE_VOLUME_ID" || true
-podman volume rm --force "$NIX_DB_VOLUME_ID" || true
-
-echo "Recreate empty volumes ..."
-podman volume create "$NIX_STORE_VOLUME_ID" --label="no-prune=true"
-podman volume create "$NIX_DB_VOLUME_ID" --label="no-prune=true"
-
-systemctl start podman-nix-daemon-container.service
-systemctl start gitlab-runner.service
diff --git a/nixos/tests/gitlab/runner/podman-executor/virtualization.nix b/nixos/tests/gitlab/runner/podman-executor/virtualization.nix
deleted file mode 100644
index fcb281f3fea0..000000000000
--- a/nixos/tests/gitlab/runner/podman-executor/virtualization.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ ... }:
-{
-  virtualisation.podman = {
-    enable = true;
-
-    # Create a `docker` alias for podman, to use it as a drop-in replacement
-    # dockerCompat = true;
-    dockerSocket = {
-      enable = true;
-    };
-
-    # Required for containers under podman-compose to be able to talk to each other.
-    defaultNetwork.settings.dns_enabled = true;
-
-    autoPrune = {
-      dates = "weekly";
-      flags = [
-        "--filter"
-        "label!=no-prune"
-        "--volumes"
-        "--log-level"
-        "debug"
-      ];
-    };
-  };
-
-  virtualisation.containers.storage.settings = {
-    storage = {
-      driver = "overlay";
-      graphroot = "/var/lib/containers/storage";
-      runroot = "/run/containers/storage";
-
-      # Does not work currently.
-      options.overlay = {
-        mountopt = "nodev,metacopy=on";
-      };
-    };
-  };
-}
diff --git a/nixos/tests/gitlab/runner/podman-runner/default.nix b/nixos/tests/gitlab/runner/podman-runner/default.nix
new file mode 100644
index 000000000000..d634974154e0
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/default.nix
@@ -0,0 +1,394 @@
+{ runnerConfig }:
+# Gitlab Runner Module
+#
+# This module will add a Gitlab-Runner
+# configured similar to https://wiki.nixos.org/wiki/Gitlab_runner
+# with a nix-daemon running in a podman container `nix-daemon-container`.
+#
+# - The volumes from the `nix-daemon-container` will get mounted to
+#   each job container which Gitlab starts, which gives them access
+#   to a commonly shared Nix store.
+#
+#   - The `/nix/store` inside the job container
+#     (either image `alpineImage` or `ubuntuImage` or `nixImage`)
+#     will be read-only and nix can only store stuff into this path by using the
+#     `NIX_DAEMON` env. variable which lets it communicate through the
+#     mounted daemon socket.
+#   - Since the `/nix/store` path of the job container is mounted over from the
+#     volume of `nix-daemon-container`, everything in that folder is lost.
+#     We make sure the shared `/nix/store` has all bootstrap tools and currently we also
+#     add these to the job images to make the symlinks in `/bin/...`
+#     (TODO: since we only need the symlinks -> that could be optimized maybe).
+#
+# - The `podman-daemon-socket` volume gets mounted to the job container
+#   enabling it to use `podman`.
+#   Note: The job container instance is not using the system `podman` running in NixOS.
+#   Its a dedicated podman service `podmanDaemonContainer`
+#   running as `--privileged`
+#   [non-rootless container](https://rootlesscontaine.rs/#what-are-rootless-containers-and-what-are-not).
+#   (TODO: This podman instance could be maybe run as rootless
+#   container under a user `ci` and a separated Gitlab Runner could
+#   run over this socket, effectively run only rootless containers.)
+#
+# - There is also a prebuild script which is started on every job.
+#   See `scripts/prebuild.nix` to setup some missing stuff.
+#
+# Debugging on the VM:
+# - You can use `journalclt -u gitlab-runner.service`.
+# - Also inside `~/custodian` (clone this repo there)
+#   you can run `cd tools/nix/vm && just vm::status`
+#   to get some information about the
+#   running stuff.
+# - You can clean all logs with `journalclt --vacuume-time=1s`
+# - Also you can run `btop` on the machine to inspect the performance.
+#
+# TODO: use `.execConfig` on `gitlab-runner.service` created
+#       to set `.execConfig.User = 'ci'`
+#       and see if we can start it with out requiring root.
+{
+  lib,
+  pkgs,
+  ...
+}:
+let
+  fs = lib.fileset;
+
+  nixRepo = pkgs.fetchFromGitHub {
+    owner = "NixOS";
+    repo = "nix";
+    rev = "2.32.4";
+    hash = "sha256-8QYnRyGOTm3h/Dp8I6HCmQzlO7C009Odqyp28pTWgcY=";
+  };
+
+  # Either we use a Nix as the base image or Alpine.
+  imageNames = {
+    default = imageNames.alpine;
+
+    alpine = "local/alpine";
+    nix = "local/nix";
+    ubuntu = "local/ubuntu";
+
+    all = with imageNames; [
+      alpine
+      nix
+      ubuntu
+    ];
+  };
+
+  noPruneLabels = {
+    no-prune = "true";
+  };
+
+  # This derivation will contain a folder `/etc`
+  # If its added to `contents` all files in the
+  # derivation will be symlinked in `/`.
+  auxRootFiles = fs.toSource {
+    root = ./root;
+    fileset = ./root/etc;
+  };
+
+  preBuildScript = pkgs.callPackage ./scripts/prebuild.nix { };
+
+  bootstrapPkgs = [
+    pkgs.just
+    pkgs.cachix
+    pkgs.nix
+    pkgs.cacert
+    (lib.hiPrio pkgs.coreutils)
+    pkgs.findutils
+    (lib.hiPrio pkgs.git)
+    pkgs.openssh
+    pkgs.bash
+
+    pkgs.podman # For nested containers.
+
+    preBuildScript
+  ];
+
+  toEnvList = envs: lib.mapAttrsToList (k: v: "${k}=${v}") envs;
+
+  # This is the Nix base image.
+  nixImageBase = pkgs.callPackage (import (nixRepo + "/docker.nix")) {
+    name = "local/nix-base";
+    tag = "latest";
+
+    bundleNixpkgs = false;
+    maxLayers = 2;
+
+    # You can add here a user with uid,gid,uname,gname etc.
+    # We are using root.
+
+    # The Nix store needs all packages which we have as content
+    # packages in the base images.
+    # The Nix store is mounted into the base image.
+    extraPkgs = bootstrapPkgs;
+
+    nixConf = {
+      cores = "0";
+      experimental-features = [
+        "nix-command"
+        "flakes"
+      ];
+    };
+  };
+
+  # This is the daemon image which provides the store
+  # as volumes.
+  nixDaemonImage = pkgs.dockerTools.buildLayeredImage {
+    fromImage = nixImageBase;
+    name = "local/nix-daemon";
+    tag = "latest";
+
+    contents = [ auxRootFiles ];
+
+    config = {
+      Volumes = {
+        "/nix/store" = { };
+        "/nix/var/nix/db" = { };
+        "/nix/var/nix/daemon-socket" = { };
+      };
+      Labels = noPruneLabels;
+    };
+    maxLayers = 5;
+  };
+
+  # This is the podman daemon image which enables
+  # a job image to use `podman` internally.
+  podmanDaemonImage =
+    let
+      # Update with:
+      # ```shell
+      # nix run "github:nixos/nixpkgs/nixos-unstable#nix-prefetch-docker" -- \
+      #    --image-name quay.io/podman/stable --image-tag v5.6.0
+      # ```
+      base = pkgs.dockerTools.pullImage {
+        imageName = "quay.io/podman/stable";
+        imageDigest = "sha256:7c9381b9af167cf2218831c3af3135856c99f488b543b78435c8f18e19ad739a";
+        hash = "sha256-pXXCu13fB/RN9qx8iLhE5Kko6glTrFrRhR7fo2OS7V0=";
+        finalImageName = "quay.io/podman/stable";
+        finalImageTag = "v5.6.0";
+      };
+    in
+    pkgs.dockerTools.buildLayeredImage {
+      fromImage = base;
+      name = "local/podman-daemon";
+      tag = "latest";
+
+      config = {
+        Labels = noPruneLabels;
+      };
+    };
+
+  jobImages = {
+    # The base image
+    nix = pkgs.dockerTools.buildLayeredImage {
+      fromImage = nixImageBase;
+      name = imageNames.nix;
+      tag = "latest";
+
+      # Stuff gets mounted into the container here.
+      contents = bootstrapPkgs ++ [ auxRootFiles ];
+
+      config = {
+        Labels = noPruneLabels;
+        Env = toEnvList envs.nix;
+      };
+      maxLayers = 4;
+    };
+
+    # This is the analog image to `local/nix` but alpine based.
+    alpine =
+      let
+        # Update with:
+        # ```shell
+        # nix run "github:nixos/nixpkgs/nixos-unstable#nix-prefetch-docker" -- --image-name alpine --image-tag latest
+        # ```
+        alpineBase = pkgs.dockerTools.pullImage {
+          imageName = "alpine";
+          imageDigest = "sha256:beefdbd8a1da6d2915566fde36db9db0b524eb737fc57cd1367effd16dc0d06d";
+          sha256 = "0gf7wbjp37zbni3pz8vdgq1mss6mz69wynms0gqhq7lsxfmg9xj9";
+          finalImageName = "alpine";
+          finalImageTag = "latest";
+        };
+      in
+      (pkgs.dockerTools.buildLayeredImage {
+        fromImage = alpineBase;
+        name = imageNames.alpine;
+        tag = "latest";
+
+        # We need these packages in the container, to create the symlinks in `/bin/...`.
+        # TODO: How to only keep the symlink and strip everything from /nix/store
+        # because it anyway gets overmounted.
+        contents = bootstrapPkgs ++ [ auxRootFiles ];
+
+        config = {
+          Labels = noPruneLabels;
+          Env = toEnvList envs.alpine;
+        };
+
+        # Only if `build buildLayeredImage`.
+        maxLayers = 15;
+      });
+
+    # This is the analog image to `local/nix` but ubuntu based.
+    ubuntu =
+      let
+        # Update with:
+        # ```shell
+        # nix run "github:nixos/nixpkgs/nixos-unstable#nix-prefetch-docker" -- \
+        #   --image-name ubuntu --image-tag latest
+        # ```
+        ubuntuBase = pkgs.dockerTools.pullImage {
+          imageName = "ubuntu";
+          imageDigest = "sha256:1e622c5f073b4f6bfad6632f2616c7f59ef256e96fe78bf6a595d1dc4376ac02";
+          hash = "sha256-aC8SgxdcMSaaU89YMr/uwE022Yqey2frmeZqr+L1xEU=";
+          finalImageName = "ubuntu";
+          finalImageTag = "latest";
+        };
+      in
+      (pkgs.dockerTools.buildLayeredImage {
+        fromImage = ubuntuBase;
+        name = imageNames.ubuntu;
+        tag = "latest";
+
+        # We need these packages in the container, to create the symlinks
+        # TODO: How to only keep the symlink and strip everything from /nix/store
+        # because it anyway gets overmounted.
+        contents = bootstrapPkgs ++ [ auxRootFiles ];
+
+        config = {
+          Labels = noPruneLabels;
+          Env = toEnvList envs.ubuntu;
+        };
+
+        # Only if `build buildLayeredImage`.
+        maxLayers = 15;
+      });
+  };
+
+  nixDaemonContainer = {
+    imageFile = nixDaemonImage;
+    image = "local/nix-daemon:latest";
+
+    # NOTE: These volumes overmount what is in the job images.
+    volumes = [
+      "nix-daemon-store:/nix/store"
+      "nix-daemon-db:/nix/var/nix/db"
+      "nix-daemon-socket:/nix/var/nix/daemon-socket"
+    ];
+    cmd = [
+      "nix"
+      "daemon"
+    ];
+  };
+
+  podmanDaemonContainer = {
+    imageFile = podmanDaemonImage;
+    image = "local/podman-daemon:latest";
+    volumes = [
+      "podman-daemon-socket:/run/podman"
+      "podman-cache:/var/lib/container"
+      # Shared images, currently not needed.
+      "podman-shared:/var/lib/shared:ro"
+    ];
+    privileged = true;
+    cmd = [
+      "podman"
+      "system"
+      "service"
+      "--time=0"
+      "unix:///run/podman/podman.sock"
+      "--log-level"
+      "info"
+    ];
+  };
+
+  # Environment variables for all job containers.
+  envs = rec {
+    daemons = {
+      # Access to the nix daemon.
+      NIX_REMOTE = "daemon";
+      # Access to podman.
+      CONTAINER_HOST = "unix:///run/podman/podman.sock";
+    };
+
+    nix = daemons // {
+      IMAGE_OS_DIST = "nixos";
+    };
+
+    alpine = daemons // {
+      IMAGE_OS_DIST = "alpine";
+
+      USER = "root";
+      PATH = "/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/bin:/sbin:/usr/bin:/usr/sbin";
+      SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
+      NIX_SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
+    };
+
+    ubuntu = alpine // {
+      IMAGE_OS_DIST = "ubuntu";
+    };
+  };
+
+  registrationFlags = [
+    "--docker-volumes"
+    "gitlab-runner-scratch:/scratch"
+
+    "--docker-volumes"
+    "podman-daemon-socket:/run/podman"
+
+    "--docker-volumes-from"
+    "nix-daemon-container:ro"
+
+    "--docker-pull-policy"
+    "if-not-present"
+
+    "--docker-allowed-pull-policies"
+    "if-not-present"
+
+    "--docker-host"
+    "unix:///var/run/podman/podman.sock"
+
+    "--docker-network-mode"
+    "host"
+  ];
+
+in
+{
+  imports = [ ./virtualization.nix ];
+
+  virtualisation.oci-containers = {
+    backend = "podman";
+
+    containers = {
+      nix-daemon-container = nixDaemonContainer;
+      podman-daemon-container = podmanDaemonContainer;
+    }
+    //
+      # Workaround to add the job images to the registry.
+      (lib.concatMapAttrs (name: image: {
+        "container-${name}" = {
+          imageFile = jobImages.${name};
+          image = "${imageNames.${name}}:latest";
+          cmd = [ "true" ];
+        };
+      }) jobImages);
+  };
+
+  # Define the Gitlab Runner.
+  services.gitlab-runner.services.podman-runner = {
+    description = runnerConfig.desc;
+
+    inherit registrationFlags;
+
+    authenticationTokenConfigFile = runnerConfig.tokenFile;
+
+    executor = "docker";
+    dockerImage = imageNames.default;
+    dockerAllowedImages = [ ];
+    dockerPrivileged = false;
+    requestConcurrency = 4;
+
+    preBuildScript = "${preBuildScript}/bin/gitlab-runner-pre-build-script";
+  };
+}
diff --git a/nixos/tests/gitlab/runner/podman-runner/root/README.md b/nixos/tests/gitlab/runner/podman-runner/root/README.md
new file mode 100644
index 000000000000..9a844d036432
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/root/README.md
@@ -0,0 +1,10 @@
+# Content
+
+These are some files which are copied to the image in the runner needed for
+`buildah` (`podman`).
+
+## Reference
+
+```shell
+just update-root-files
+```
diff --git a/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/containers.conf b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/containers.conf
new file mode 100644
index 000000000000..0bf45cd2a1a1
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/containers.conf
@@ -0,0 +1,2 @@
+[engine]
+cgroup_manager = "cgroupfs"
diff --git a/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/mounts.conf b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/mounts.conf
new file mode 100644
index 000000000000..b54e7222210b
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/mounts.conf
@@ -0,0 +1,2 @@
+/run/secrets/etc-pki-entitlement:/run/secrets/etc-pki-entitlement
+/run/secrets/rhsm:/run/secrets/rhsm
diff --git a/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/policy.json b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/policy.json
new file mode 100644
index 000000000000..4724dd816814
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/policy.json
@@ -0,0 +1,12 @@
+{
+  "default": [
+    {
+      "type": "insecureAcceptAnything"
+    }
+  ],
+  "transports": {
+    "docker-daemon": {
+      "": [{ "type": "insecureAcceptAnything" }]
+    }
+  }
+}
diff --git a/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.conf b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.conf
new file mode 100644
index 000000000000..bfe0335521df
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.conf
@@ -0,0 +1,79 @@
+# For more information on this configuration file, see containers-registries.conf(5).
+#
+# NOTE: RISK OF USING UNQUALIFIED IMAGE NAMES
+# We recommend always using fully qualified image names including the registry
+# server (full dns name), namespace, image name, and tag
+# (e.g., registry.redhat.io/ubi8/ubi:latest). Pulling by digest (i.e.,
+# quay.io/repository/name@digest) further eliminates the ambiguity of tags.
+# When using short names, there is always an inherent risk that the image being
+# pulled could be spoofed. For example, a user wants to pull an image named
+# `foobar` from a registry and expects it to come from myregistry.com. If
+# myregistry.com is not first in the search list, an attacker could place a
+# different `foobar` image at a registry earlier in the search list. The user
+# would accidentally pull and run the attacker's image and code rather than the
+# intended content. We recommend only adding registries which are completely
+# trusted (i.e., registries which don't allow unknown or anonymous users to
+# create accounts with arbitrary names). This will prevent an image from being
+# spoofed, squatted or otherwise made insecure.  If it is necessary to use one
+# of these registries, it should be added at the end of the list.
+#
+# # An array of host[:port] registries to try when pulling an unqualified image, in order.
+# unqualified-search-registries = ["example.com"]
+unqualified-search-registries = ["registry.fedoraproject.org", "registry.access.redhat.com", "docker.io"]
+#
+# [[registry]]
+# # The "prefix" field is used to choose the relevant [[registry]] TOML table;
+# # (only) the TOML table with the longest match for the input image name
+# # (taking into account namespace/repo/tag/digest separators) is used.
+# #
+# # The prefix can also be of the form: *.example.com for wildcard subdomain
+# # matching.
+# #
+# # If the prefix field is missing, it defaults to be the same as the "location" field.
+# prefix = "example.com/foo"
+#
+# # If true, unencrypted HTTP as well as TLS connections with untrusted
+# # certificates are allowed.
+# insecure = false
+#
+# # If true, pulling images with matching names is forbidden.
+# blocked = false
+#
+# # The physical location of the "prefix"-rooted namespace.
+# #
+# # By default, this is equal to "prefix" (in which case "prefix" can be omitted
+# # and the [[registry]] TOML table can only specify "location").
+# #
+# # Example: Given
+# #   prefix = "example.com/foo"
+# #   location = "internal-registry-for-example.com/bar"
+# # requests for the image example.com/foo/myimage:latest will actually work with the
+# # internal-registry-for-example.com/bar/myimage:latest image.
+#
+# # The location can be empty if prefix is in a
+# # wildcarded format: "*.example.com". In this case, the input reference will
+# # be used as-is without any rewrite.
+# location = internal-registry-for-example.com/bar"
+#
+# # (Possibly-partial) mirrors for the "prefix"-rooted namespace.
+# #
+# # The mirrors are attempted in the specified order; the first one that can be
+# # contacted and contains the image will be used (and if none of the mirrors contains the image,
+# # the primary location specified by the "registry.location" field, or using the unmodified
+# # user-specified reference, is tried last).
+# #
+# # Each TOML table in the "mirror" array can contain the following fields, with the same semantics
+# # as if specified in the [[registry]] TOML table directly:
+# # - location
+# # - insecure
+# [[registry.mirror]]
+# location = "example-mirror-0.local/mirror-for-foo"
+# [[registry.mirror]]
+# location = "example-mirror-1.local/mirrors/foo"
+# insecure = true
+# # Given the above, a pull of example.com/foo/image:latest will try:
+# # 1. example-mirror-0.local/mirror-for-foo/image:latest
+# # 2. example-mirror-1.local/mirrors/foo/image:latest
+# # 3. internal-registry-for-example.com/bar/image:latest
+# # in order, and use the first one that exists.
+short-name-mode = "enforcing"
diff --git a/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.conf.d/000-shortnames.conf b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.conf.d/000-shortnames.conf
new file mode 100644
index 000000000000..45fbe17958da
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.conf.d/000-shortnames.conf
@@ -0,0 +1,136 @@
+[aliases]
+  # almalinux
+  "almalinux" = "docker.io/library/almalinux"
+  "almalinux-minimal" = "docker.io/library/almalinux-minimal"
+  # Amazon Linux
+  "amazonlinux" = "public.ecr.aws/amazonlinux/amazonlinux"
+  # Arch Linux
+  "archlinux" = "docker.io/library/archlinux"
+  # centos
+  "centos" = "quay.io/centos/centos"
+  # containers
+  "skopeo" = "quay.io/skopeo/stable"
+  "buildah" = "quay.io/buildah/stable"
+  "podman" = "quay.io/podman/stable"
+  "hello" = "quay.io/podman/hello"
+  "hello-world" = "quay.io/podman/hello"
+  # docker
+  "alpine" = "docker.io/library/alpine"
+  "docker" = "docker.io/library/docker"
+  "registry" = "docker.io/library/registry"
+  "swarm" = "docker.io/library/swarm"
+  # Fedora
+  "fedora-bootc" = "registry.fedoraproject.org/fedora-bootc"
+  "fedora-minimal" = "registry.fedoraproject.org/fedora-minimal"
+  "fedora" = "registry.fedoraproject.org/fedora"
+  # Gentoo
+  "gentoo" = "docker.io/gentoo/stage3"
+  # openSUSE
+  "opensuse/tumbleweed" = "registry.opensuse.org/opensuse/tumbleweed"
+  "opensuse/tumbleweed-dnf" = "registry.opensuse.org/opensuse/tumbleweed-dnf"
+  "opensuse/tumbleweed-microdnf" = "registry.opensuse.org/opensuse/tumbleweed-microdnf"
+  "opensuse/leap" = "registry.opensuse.org/opensuse/leap"
+  "opensuse/busybox" = "registry.opensuse.org/opensuse/busybox"
+  "tumbleweed" = "registry.opensuse.org/opensuse/tumbleweed"
+  "tumbleweed-dnf" = "registry.opensuse.org/opensuse/tumbleweed-dnf"
+  "tumbleweed-microdnf" = "registry.opensuse.org/opensuse/tumbleweed-microdnf"
+  "leap" = "registry.opensuse.org/opensuse/leap"
+  "leap-dnf" = "registry.opensuse.org/opensuse/leap-dnf"
+  "leap-microdnf" = "registry.opensuse.org/opensuse/leap-microdnf"
+  "tw-busybox" = "registry.opensuse.org/opensuse/busybox"
+  # SUSE
+  "suse/sle15" = "registry.suse.com/suse/sle15"
+  "suse/sles12sp5" = "registry.suse.com/suse/sles12sp5"
+  "suse/sles12sp4" = "registry.suse.com/suse/sles12sp4"
+  "suse/sles12sp3" = "registry.suse.com/suse/sles12sp3"
+  "sle15" = "registry.suse.com/suse/sle15"
+  "sles12sp5" = "registry.suse.com/suse/sles12sp5"
+  "sles12sp4" = "registry.suse.com/suse/sles12sp4"
+  "sles12sp3" = "registry.suse.com/suse/sles12sp3"
+  "bci/bci-base" = "registry.suse.com/bci/bci-base"
+  "bci/bci-micro" = "registry.suse.com/bci/bci-micro"
+  "bci/bci-minimal" = "registry.suse.com/bci/bci-minimal"
+  "bci/bci-busybox" = "registry.suse.com/bci/bci-busybox"
+  # Red Hat Enterprise Linux
+  "rhel" = "registry.access.redhat.com/rhel"
+  "rhel6" = "registry.access.redhat.com/rhel6"
+  "rhel7" = "registry.access.redhat.com/rhel7"
+  "rhel7.9" = "registry.access.redhat.com/rhel7.9"
+  "rhel-atomic" = "registry.access.redhat.com/rhel-atomic"
+  "rhel9-bootc" = "registry.redhat.io/rhel9/rhel-bootc"
+  "rhel-minimal" = "registry.access.redhat.com/rhel-minimal"
+  "rhel-init" = "registry.access.redhat.com/rhel-init"
+  "rhel7-atomic" = "registry.access.redhat.com/rhel7-atomic"
+  "rhel7-minimal" = "registry.access.redhat.com/rhel7-minimal"
+  "rhel7-init" = "registry.access.redhat.com/rhel7-init"
+  "rhel7/rhel" = "registry.access.redhat.com/rhel7/rhel"
+  "rhel7/rhel-atomic" = "registry.access.redhat.com/rhel7/rhel7/rhel-atomic"
+  "ubi7/ubi" = "registry.access.redhat.com/ubi7/ubi"
+  "ubi7/ubi-minimal" = "registry.access.redhat.com/ubi7-minimal"
+  "ubi7/ubi-init" = "registry.access.redhat.com/ubi7-init"
+  "ubi7" = "registry.access.redhat.com/ubi7"
+  "ubi7-init" = "registry.access.redhat.com/ubi7-init"
+  "ubi7-minimal" = "registry.access.redhat.com/ubi7-minimal"
+  "rhel8" = "registry.access.redhat.com/ubi8"
+  "rhel8-init" = "registry.access.redhat.com/ubi8-init"
+  "rhel8-minimal" = "registry.access.redhat.com/ubi8-minimal"
+  "rhel8-micro" = "registry.access.redhat.com/ubi8-micro"
+  "ubi8" = "registry.access.redhat.com/ubi8"
+  "ubi8-minimal" = "registry.access.redhat.com/ubi8-minimal"
+  "ubi8-init" = "registry.access.redhat.com/ubi8-init"
+  "ubi8-micro" = "registry.access.redhat.com/ubi8-micro"
+  "ubi8/ubi" = "registry.access.redhat.com/ubi8/ubi"
+  "ubi8/ubi-minimal" = "registry.access.redhat.com/ubi8-minimal"
+  "ubi8/ubi-init" = "registry.access.redhat.com/ubi8-init"
+  "ubi8/ubi-micro" = "registry.access.redhat.com/ubi8-micro"
+  "ubi8/podman" = "registry.access.redhat.com/ubi8/podman"
+  "ubi8/buildah" = "registry.access.redhat.com/ubi8/buildah"
+  "ubi8/skopeo" = "registry.access.redhat.com/ubi8/skopeo"
+  "rhel9" = "registry.access.redhat.com/ubi9"
+  "rhel9-init" = "registry.access.redhat.com/ubi9-init"
+  "rhel9-minimal" = "registry.access.redhat.com/ubi9-minimal"
+  "rhel9-micro" = "registry.access.redhat.com/ubi9-micro"
+  "ubi9" = "registry.access.redhat.com/ubi9"
+  "ubi9-minimal" = "registry.access.redhat.com/ubi9-minimal"
+  "ubi9-init" = "registry.access.redhat.com/ubi9-init"
+  "ubi9-micro" = "registry.access.redhat.com/ubi9-micro"
+  "ubi9/ubi" = "registry.access.redhat.com/ubi9/ubi"
+  "ubi9/ubi-minimal" = "registry.access.redhat.com/ubi9-minimal"
+  "ubi9/ubi-init" = "registry.access.redhat.com/ubi9-init"
+  "ubi9/ubi-micro" = "registry.access.redhat.com/ubi9-micro"
+  "ubi9/podman" = "registry.access.redhat.com/ubi9/podman"
+  "ubi9/buildah" = "registry.access.redhat.com/ubi9/buildah"
+  "ubi9/skopeo" = "registry.access.redhat.com/ubi9/skopeo"
+  # Rocky Linux
+  "rockylinux" = "docker.io/library/rockylinux"
+  # Debian
+  "debian" = "docker.io/library/debian"
+  # Kali Linux
+  "kali-bleeding-edge" = "docker.io/kalilinux/kali-bleeding-edge"
+  "kali-dev" = "docker.io/kalilinux/kali-dev"
+  "kali-experimental" = "docker.io/kalilinux/kali-experimental"
+  "kali-last-release" = "docker.io/kalilinux/kali-last-release"
+  "kali-rolling" = "docker.io/kalilinux/kali-rolling"
+  # Ubuntu
+  "ubuntu" = "docker.io/library/ubuntu"
+  # Oracle Linux
+  "oraclelinux" = "container-registry.oracle.com/os/oraclelinux"
+  # busybox
+  "busybox" = "docker.io/library/busybox"
+  # php
+  "php" = "docker.io/library/php"
+  # python
+  "python" = "docker.io/library/python"
+  # rust
+  "rust" = "docker.io/library/rust"
+  # node
+  "node" = "docker.io/library/node"
+  # Grafana Labs
+  "grafana/agent" = "docker.io/grafana/agent"
+  "grafana/grafana" = "docker.io/grafana/grafana"
+  "grafana/k6" = "docker.io/grafana/k6"
+  "grafana/loki" = "docker.io/grafana/loki"
+  "grafana/mimir" = "docker.io/grafana/mimir"
+  "grafana/oncall" = "docker.io/grafana/oncall"
+  "grafana/pyroscope" = "docker.io/grafana/pyroscope"
+  "grafana/tempo" = "docker.io/grafana/tempo"
diff --git a/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.d/default.yaml b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.d/default.yaml
new file mode 100644
index 000000000000..9e892d760b21
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.d/default.yaml
@@ -0,0 +1,27 @@
+# This is a default registries.d configuration file.  You may
+# add to this file or create additional files in registries.d/.
+#
+# lookaside: for reading/writing simple signing signatures
+# lookaside-staging: for writing simple signing signatures, preferred over lookaside
+#
+# lookaside and lookaside-staging take a value of the following:
+#   lookaside:  {schema}://location
+#
+# For reading signatures, schema may be http, https, or file.
+# For writing signatures, schema may only be file.
+
+# The default locations are built-in, for both reading and writing:
+# /var/lib/containers/sigstore for root, or
+# ~/.local/share/containers/sigstore for non-root users.
+default-docker:
+#  lookaside: https://…
+#  lookaside-staging: file:///…
+
+# The 'docker' indicator here is the start of the configuration
+# for docker registries.
+#
+# docker:
+#
+#   privateregistry.com:
+#    lookaside: https://privateregistry.com/sigstore/
+#    lookaside-staging: /mnt/nfs/privateregistry/sigstore
diff --git a/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.d/registry.access.redhat.com.yaml b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.d/registry.access.redhat.com.yaml
new file mode 100644
index 000000000000..45018d5830a7
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.d/registry.access.redhat.com.yaml
@@ -0,0 +1,3 @@
+docker:
+  registry.access.redhat.com:
+    lookaside: https://access.redhat.com/webassets/docker/content/sigstore
diff --git a/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.d/registry.redhat.io.yaml b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.d/registry.redhat.io.yaml
new file mode 100644
index 000000000000..ba1769320ce7
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/registries.d/registry.redhat.io.yaml
@@ -0,0 +1,3 @@
+docker:
+  registry.redhat.io:
+    lookaside: https://registry.redhat.io/containers/sigstore
diff --git a/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/storage.conf b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/storage.conf
new file mode 100644
index 000000000000..99a4ac7b1783
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/root/etc/containers/storage.conf
@@ -0,0 +1,177 @@
+# This file is the configuration file for all tools
+# that use the containers/storage library. The storage.conf file
+# overrides all other storage.conf files. Container engines using the
+# container/storage library do not inherit fields from other storage.conf
+# files.
+#
+#  Note: The storage.conf file overrides other storage.conf files based on this precedence:
+#      /usr/containers/storage.conf
+#      /etc/containers/storage.conf
+#      $HOME/.config/containers/storage.conf
+#      $XDG_CONFIG_HOME/containers/storage.conf (If XDG_CONFIG_HOME is set)
+# See man 5 containers-storage.conf for more information
+# The "container storage" table contains all of the server options.
+[storage]
+
+# Default Storage Driver, Must be set for proper operation.
+driver = "overlay"
+
+# Temporary storage location
+runroot = "/run/containers/storage"
+
+# Primary Read/Write location of container storage
+# When changing the graphroot location on an SELINUX system, you must
+# ensure  the labeling matches the default locations labels with the
+# following commands:
+# semanage fcontext -a -e /var/lib/containers/storage /NEWSTORAGEPATH
+# restorecon -R -v /NEWSTORAGEPATH
+graphroot = "/var/lib/containers/storage"
+
+# Optional alternate location of image store if a location separate from the
+# container store is required. If set, it must be different than graphroot.
+# imagestore = ""
+
+
+# Storage path for rootless users
+#
+# rootless_storage_path = "$HOME/.local/share/containers/storage"
+
+# Transient store mode makes all container metadata be saved in temporary storage
+# (i.e. runroot above). This is faster, but doesn't persist across reboots.
+# Additional garbage collection must also be performed at boot-time, so this
+# option should remain disabled in most configurations.
+# transient_store = true
+
+[storage.options]
+# Storage options to be passed to underlying storage drivers
+
+# AdditionalImageStores is used to pass paths to additional Read/Only image stores
+# Must be comma separated list.
+additionalimagestores = [
+"/var/lib/shared",
+"/usr/lib/containers/storage",
+]
+
+# Allows specification of how storage is populated when pulling images. This
+# option can speed the pulling process of images compressed with format
+# zstd:chunked. Containers/storage looks for files within images that are being
+# pulled from a container registry that were previously pulled to the host.  It
+# can copy or create a hard link to the existing file when it finds them,
+# eliminating the need to pull them from the container registry. These options
+# can deduplicate pulling of content, disk storage of content and can allow the
+# kernel to use less memory when running containers.
+
+# containers/storage supports four keys
+#   * enable_partial_images="true" | "false"
+#     Tells containers/storage to look for files previously pulled in storage
+#     rather then always pulling them from the container registry.
+#   * use_hard_links = "false" | "true"
+#     Tells containers/storage to use hard links rather then create new files in
+#     the image, if an identical file already existed in storage.
+#   * ostree_repos = ""
+#     Tells containers/storage where an ostree repository exists that might have
+#     previously pulled content which can be used when attempting to avoid
+#     pulling content from the container registry
+#   * convert_images = "false" | "true"
+#     If set to true, containers/storage will convert images to a
+#     format compatible with partial pulls in order to take advantage
+#     of local deduplication and hard linking.  It is an expensive
+#     operation so it is not enabled by default.
+pull_options = {enable_partial_images = "true", use_hard_links = "false", ostree_repos=""}
+
+# Remap-UIDs/GIDs is the mapping from UIDs/GIDs as they should appear inside of
+# a container, to the UIDs/GIDs as they should appear outside of the container,
+# and the length of the range of UIDs/GIDs.  Additional mapped sets can be
+# listed and will be heeded by libraries, but there are limits to the number of
+# mappings which the kernel will allow when you later attempt to run a
+# container.
+#
+# remap-uids = "0:1668442479:65536"
+# remap-gids = "0:1668442479:65536"
+
+# Remap-User/Group is a user name which can be used to look up one or more UID/GID
+# ranges in the /etc/subuid or /etc/subgid file.  Mappings are set up starting
+# with an in-container ID of 0 and then a host-level ID taken from the lowest
+# range that matches the specified name, and using the length of that range.
+# Additional ranges are then assigned, using the ranges which specify the
+# lowest host-level IDs first, to the lowest not-yet-mapped in-container ID,
+# until all of the entries have been used for maps. This setting overrides the
+# Remap-UIDs/GIDs setting.
+#
+# remap-user = "containers"
+# remap-group = "containers"
+
+# Root-auto-userns-user is a user name which can be used to look up one or more UID/GID
+# ranges in the /etc/subuid and /etc/subgid file.  These ranges will be partitioned
+# to containers configured to create automatically a user namespace.  Containers
+# configured to automatically create a user namespace can still overlap with containers
+# having an explicit mapping set.
+# This setting is ignored when running as rootless.
+# root-auto-userns-user = "storage"
+#
+# Auto-userns-min-size is the minimum size for a user namespace created automatically.
+# auto-userns-min-size=1024
+#
+# Auto-userns-max-size is the maximum size for a user namespace created automatically.
+# auto-userns-max-size=65536
+
+[storage.options.overlay]
+# ignore_chown_errors can be set to allow a non privileged user running with
+# a single UID within a user namespace to run containers. The user can pull
+# and use any image even those with multiple uids.  Note multiple UIDs will be
+# squashed down to the default uid in the container.  These images will have no
+# separation between the users in the container. Only supported for the overlay
+# and vfs drivers.
+#ignore_chown_errors = "false"
+
+# Inodes is used to set a maximum inodes of the container image.
+# inodes = ""
+
+# Path to an helper program to use for mounting the file system instead of mounting it
+# directly.
+mount_program = "/usr/bin/fuse-overlayfs"
+
+# mountopt specifies comma separated list of extra mount options
+mountopt = "nodev,fsync=0"
+
+# Set to skip a PRIVATE bind mount on the storage home directory.
+# skip_mount_home = "false"
+
+# Set to use composefs to mount data layers with overlay.
+# use_composefs = "false"
+
+# Size is used to set a maximum size of the container image.
+# size = ""
+
+# ForceMask specifies the permissions mask that is used for new files and
+# directories.
+#
+# The values "shared" and "private" are accepted.
+# Octal permission masks are also accepted.
+#
+#  "": No value specified.
+#     All files/directories, get set with the permissions identified within the
+#     image.
+#  "private": it is equivalent to 0700.
+#     All files/directories get set with 0700 permissions.  The owner has rwx
+#     access to the files. No other users on the system can access the files.
+#     This setting could be used with networked based homedirs.
+#  "shared": it is equivalent to 0755.
+#     The owner has rwx access to the files and everyone else can read, access
+#     and execute them. This setting is useful for sharing containers storage
+#     with other users.  For instance have a storage owned by root but shared
+#     to rootless users as an additional store.
+#     NOTE:  All files within the image are made readable and executable by any
+#     user on the system. Even /etc/shadow within your image is now readable by
+#     any user.
+#
+#   OCTAL: Users can experiment with other OCTAL Permissions.
+#
+#  Note: The force_mask Flag is an experimental feature, it could change in the
+#  future.  When "force_mask" is set the original permission mask is stored in
+#  the "user.containers.override_stat" xattr and the "mount_program" option must
+#  be specified. Mount programs like "/usr/bin/fuse-overlayfs" present the
+#  extended attribute permissions to processes within containers rather than the
+#  "force_mask"  permissions.
+#
+# force_mask = ""
diff --git a/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix b/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix
new file mode 100644
index 000000000000..e5cc500b8426
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix
@@ -0,0 +1,84 @@
+{ writeShellScriptBin, nix }:
+writeShellScriptBin "gitlab-runner-pre-build-script"
+  # bash
+  ''
+    set -e
+    set -u
+
+    function section_start() {
+        local name="$1"
+        shift
+        echo -e "\e[0Ksection_start:$(date +%s):$name[collapsed=true]\r\e[0K$*"
+    }
+
+    function section_end() {
+        local name="$1"
+        echo -e "\e[0Ksection_end:$(date +%s):$name\r\e[0K"
+    }
+
+    function setup_nixos() {
+        # We need to allow modification of nix config for cachix as
+        # otherwise it is link to the read only file in the store.
+        cp --remove-destination \
+            "$(readlink -f /etc/nix/nix.conf)" /etc/nix/nix.conf
+
+        # shellcheck disable=SC1091
+        . "${nix}/etc/profile.d/nix-daemon.sh"
+    }
+
+    function setup_non_nixos() {
+        # shellcheck disable=SC2174
+        {
+            echo "Set missing '/nix/var' directories."
+            mkdir -p -m 0755 /nix/var/log/nix/drvs
+            mkdir -p -m 0755 /nix/var/nix/gcroots
+            mkdir -p -m 0755 /nix/var/nix/profiles
+            mkdir -p -m 0755 /nix/var/nix/temproots
+            mkdir -p -m 0755 /nix/var/nix/userpool
+            mkdir -p -m 1777 /nix/var/nix/gcroots/per-user
+            mkdir -p -m 1777 /nix/var/nix/profiles/per-user
+            mkdir -p -m 0755 /nix/var/nix/profiles/per-user/root
+
+            echo "Set missing '~/.nix-defexpr'."
+            mkdir -p -m 0700 ~/.nix-defexpr
+        }
+
+        echo "Source 'nix-daemon.sh'."
+        # shellcheck disable=SC1091
+        . "${nix}/etc/profile.d/nix-daemon.sh"
+
+        echo "Set nix experimental features."
+        mkdir -p ~/.config/nix
+        touch ~/.config/nix/nix.conf
+        echo "experimental-features = nix-command flakes" >>~/.config/nix/nix.conf
+    }
+
+    function setup_pipeline_scratch_dir() {
+        scratch_dir="/scratch/$CI_PIPELINE_ID"
+
+        echo "Create scrtach directory for pipeline: $scratch_dir"
+        mkdir -p "$scratch_dir" || {
+            echo "Could not create scratch dir '$scratch_dir'." >&2
+            exit 1
+        }
+
+        export CI_CUSTODIAN_SCRATCH_DIR="$scratch_dir"
+    }
+
+    function main() {
+        if [ "$IMAGE_OS_DIST" = "ubuntu" ] || [ "$IMAGE_OS_DIST" = "alpine" ]; then
+            setup_non_nixos
+        elif [ "$IMAGE_OS_DIST" = "nixos" ]; then
+            setup_nixos
+        else
+            echo "OS not implemented."
+            exit 1
+        fi
+
+        setup_pipeline_scratch_dir
+    }
+
+    section_start gitlab-runner-prebuild "Gitlab-Runner PreBuild Script"
+    main "$@"
+    section_end gitlab-runner-prebuild
+  ''
diff --git a/nixos/tests/gitlab/runner/podman-runner/scripts/recreate-nix-daemon-store.sh b/nixos/tests/gitlab/runner/podman-runner/scripts/recreate-nix-daemon-store.sh
new file mode 100755
index 000000000000..8765396935eb
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/scripts/recreate-nix-daemon-store.sh
@@ -0,0 +1,42 @@
+#!/usr/bin/env bash
+set -eu
+
+[ "$(hostname)" = "vm-gitlab-runner" ] || {
+    echo "error: you do not seem to be logged in on the vm."
+    exit 1
+}
+
+NIX_STORE_VOLUME_ID=$(podman container inspect -f "{{ json .Mounts }}" nix-daemon-container |
+    jq -r '.[] | select(.Type == "volume" and .Destination == "/nix/store") | .Name')
+
+NIX_DB_VOLUME_ID=$(podman container inspect -f "{{ json .Mounts }}" nix-daemon-container |
+    jq -r '.[] | select(.Type == "volume" and .Destination == "/nix/var/nix/db") | .Name')
+
+[ -n "$NIX_STORE_VOLUME_ID" ] || {
+    echo "Could not determine podman volume with nix store in 'nix-daemon-container'." >&2
+    exit 1
+}
+
+echo "NIX_STORE_VOLUME_ID: $NIX_STORE_VOLUME_ID"
+echo "NIX_DB_VOLUME_ID: $NIX_DB_VOLUME_ID"
+
+if [ "${1:-}" = "--force" ]; then
+    just podman-remove-containers
+fi
+echo "Stopping gitlab runner ..."
+systemctl stop gitlab-runner.service
+
+echo "Remove podman-nix-daemon-container..."
+systemctl stop podman-nix-daemon-container.service
+podman container stop nix-daemon-container || true
+
+echo "Delete nix-daemon-store and nix-daemon-db..."
+podman volume rm --force "$NIX_STORE_VOLUME_ID" || true
+podman volume rm --force "$NIX_DB_VOLUME_ID" || true
+
+echo "Recreate empty volumes ..."
+podman volume create "$NIX_STORE_VOLUME_ID" --label="no-prune=true"
+podman volume create "$NIX_DB_VOLUME_ID" --label="no-prune=true"
+
+systemctl start podman-nix-daemon-container.service
+systemctl start gitlab-runner.service
diff --git a/nixos/tests/gitlab/runner/podman-runner/virtualization.nix b/nixos/tests/gitlab/runner/podman-runner/virtualization.nix
new file mode 100644
index 000000000000..fcb281f3fea0
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/virtualization.nix
@@ -0,0 +1,39 @@
+{ ... }:
+{
+  virtualisation.podman = {
+    enable = true;
+
+    # Create a `docker` alias for podman, to use it as a drop-in replacement
+    # dockerCompat = true;
+    dockerSocket = {
+      enable = true;
+    };
+
+    # Required for containers under podman-compose to be able to talk to each other.
+    defaultNetwork.settings.dns_enabled = true;
+
+    autoPrune = {
+      dates = "weekly";
+      flags = [
+        "--filter"
+        "label!=no-prune"
+        "--volumes"
+        "--log-level"
+        "debug"
+      ];
+    };
+  };
+
+  virtualisation.containers.storage.settings = {
+    storage = {
+      driver = "overlay";
+      graphroot = "/var/lib/containers/storage";
+      runroot = "/run/containers/storage";
+
+      # Does not work currently.
+      options.overlay = {
+        mountopt = "nodev,metacopy=on";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/gitlab/runner/shell-executor.nix b/nixos/tests/gitlab/runner/shell-executor.nix
deleted file mode 100644
index 6f4089a92bd9..000000000000
--- a/nixos/tests/gitlab/runner/shell-executor.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  runnerConfig,
-}:
-# This is the runner config for the `nixosConfiguration.services.gitlab-runner.services.X`
-{
-  services.gitlab-runner.services = {
-    description = runnerConfig.desc;
-    authenticationTokenConfigFile = runnerConfig.tokenFile;
-
-    executor = "shell";
-  };
-}
diff --git a/nixos/tests/gitlab/runner/shell-runner.nix b/nixos/tests/gitlab/runner/shell-runner.nix
new file mode 100644
index 000000000000..da2eaa1b94ea
--- /dev/null
+++ b/nixos/tests/gitlab/runner/shell-runner.nix
@@ -0,0 +1,12 @@
+{
+  runnerConfig,
+}:
+# This is the runner config for the `nixosConfiguration.services.gitlab-runner.services.X`
+{
+  services.gitlab-runner.services.shell-runner = {
+    description = runnerConfig.desc;
+    authenticationTokenConfigFile = runnerConfig.tokenFile;
+
+    executor = "shell";
+  };
+}
