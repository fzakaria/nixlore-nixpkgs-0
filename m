From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] fix: update documentation
Date: Mon, 08 Sep 2025 09:46:56 +0000
Message-ID: <441161.patch.20bbb9af3b90@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/20bbb9af3b902c5dd8854aabdf7699589c60b973
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |   4 +-
 .../example/get-podman-config-files.nix       |  24 --
 .../example/runner-prebuild-script.nix        |  84 -----
 .../gitlab-runner/example/runner.nix          | 310 ------------------
 .../gitlab-runner/runner.md                   |  61 ++--
 5 files changed, 35 insertions(+), 448 deletions(-)
 delete mode 100644 nixos/modules/services/continuous-integration/gitlab-runner/example/get-podman-config-files.nix
 delete mode 100644 nixos/modules/services/continuous-integration/gitlab-runner/example/runner-prebuild-script.nix
 delete mode 100644 nixos/modules/services/continuous-integration/gitlab-runner/example/runner.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 1add75cd1335..4eb7dc94da62 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -38,8 +38,8 @@
   "module-boot-plymouth-tpm2-totp-quick-start-enable": [
     "index.html#module-boot-plymouth-tpm2-totp-quick-start-enable"
   ],
-  "module-service-gitlab-runner": [
-    "index.html#module-service-gitlab-runner#module-service-gitlab-runner"
+  "module-services-gitlab-runner": [
+    "index.html#module-services-gitlab-runner"
   ],
   "sec-override-nixos-test": [
     "index.html#sec-override-nixos-test"
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/example/get-podman-config-files.nix b/nixos/modules/services/continuous-integration/gitlab-runner/example/get-podman-config-files.nix
deleted file mode 100644
index 62422dd874b9..000000000000
--- a/nixos/modules/services/continuous-integration/gitlab-runner/example/get-podman-config-files.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-let
-  pkgs = ((import <nixpkgs>) { overlays = [ ]; });
-  lib = pkgs.lib;
-  dir = builtins.toString ./.;
-in
-pkgs.writeShellScriptBin "get-podman-config-files" ''
-  dir="''${1:-${dir}}"
-  mkdir -p "$dir/root/etc" "$dir/root/run"
-  podmanExe="${lib.getExe pkgs.podman}"
-
-  function cleanup() {
-    true
-      "$podmanExe" container kill temp-buildah &>/dev/null || true
-      "$podmanExe" container rm temp-buildah &>/dev/null || true
-  }
-  trap cleanup EXIT
-  cleanup
-
-  ${lib.getExe pkgs.podman} run -d --name temp-buildah 'quay.io/buildah/stable:latest'
-  echo "Writing files to '$dir/root/etc' ..."
-
-  "$podmanExe" cp temp-buildah:/etc/containers "$dir/root/etc/"
-  ${pkgs.findutils}/bin/find "$dir/root" -type d -empty -delete
-''
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/example/runner-prebuild-script.nix b/nixos/modules/services/continuous-integration/gitlab-runner/example/runner-prebuild-script.nix
deleted file mode 100644
index e5cc500b8426..000000000000
--- a/nixos/modules/services/continuous-integration/gitlab-runner/example/runner-prebuild-script.nix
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
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/example/runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner/example/runner.nix
deleted file mode 100644
index 476a13701031..000000000000
--- a/nixos/modules/services/continuous-integration/gitlab-runner/example/runner.nix
+++ /dev/null
@@ -1,310 +0,0 @@
-{
-  lib,
-  pkgs,
-  ...
-}:
-let
-  fs = lib.fileset;
-
-  # Get the repository for Nix for building the Nix image.
-  nix = builtins.fetchGit {
-    url = "https://github.com/NixOS/nix.git";
-    ref = "master";
-  };
-
-  # Either we use a Nix as the base image or Alpine.
-  jobImageNames = {
-    default = jobImageNames.alpine;
-
-    nix = "local/nix";
-    alpine = "local/alpine";
-    ubuntu = "local/ubuntu";
-
-    all = with jobImageNames; [
-      alpine
-      nix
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
-  # NOTE: You need to run `nix run -f get-podman-config-files.nix`
-  auxRootFiles = fs.toSource {
-    root = ./root;
-    fileset = fs.gitTracked ./root/etc;
-  };
-
-  # The prebuild script which is run before every job.
-  preBuildScript = pkgs.callPackage ./scripts/runner-prebuild-script.nix { };
-
-  # Bootstrap packages which should always be in the `/nix/store`.
-  bootstrapPkgs = [
-    pkgs.nix
-    pkgs.cacert
-    (lib.hiPrio pkgs.coreutils)
-    pkgs.findutils
-    (lib.hiPrio pkgs.git)
-    pkgs.openssh
-    pkgs.bash
-  ];
-
-  toEnvList = envs: lib.mapAttrsToList (k: v: "${k}=${v}") envs;
-
-  # This is the Nix base image.
-  nixImageBase = pkgs.callPackage (import (nix.outPath + "/docker.nix")) {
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
-  # This is the daemon image which provides the store as volumes.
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
-  jobImages = {
-    # The Nix base image for jobs.
-    nix = pkgs.dockerTools.buildLayeredImage {
-      fromImage = nixImageBase;
-      name = jobImageNames.nix;
-      tag = "latest";
-
-      contents = bootstrapPkgs ++ [ auxRootFiles ];
-
-      config = {
-        Labels = noPruneLabels;
-        Env = toEnvList envs.nix;
-      };
-      maxLayers = 4;
-    };
-
-    # The Alpine base image for jobs.
-    # This is the analog image to `local/nix` but alpine based.
-    alpine = (
-      let
-        # Update with:
-        # `shell
-        # nix run "github:nixos/nixpkgs/nixos-unstable#nix-prefetch-docker" -- \
-        #   --image-name alpine --image-tag latest
-        # `
-        alpineBase = pkgs.dockerTools.pullImage {
-          imageName = "alpine";
-          imageDigest = "sha256:4bcff63911fcb4448bd4fdacec207030997caf25e9bea4045fa6c8c44de311d1";
-          hash = "sha256-1Af8p6cYQs8sxlowz4BC6lC9eAOpNWYnIhCN7BSDKL0=";
-          finalImageName = "alpine";
-          finalImageTag = "latest";
-        };
-      in
-      pkgs.dockerTools.buildLayeredImage {
-        fromImage = alpineBase;
-        name = jobImageNames.alpine;
-        tag = "latest";
-
-        # We need these packages in the container, to create the symlinks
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
-      }
-    );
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
-          imageDigest = "sha256:9cbed754112939e914291337b5e554b07ad7c392491dba6daf25eef1332a22e8";
-          hash = "sha256-h9nSeiUrM6quWG0fpl1gH2vw2Jvh7k0yfapvcoIQ4rc=";
-          finalImageName = "ubuntu";
-          finalImageTag = "latest";
-        };
-      in
-      (pkgs.dockerTools.buildLayeredImage {
-        fromImage = ubuntuBase;
-        name = jobImageNames.ubuntu;
-        tag = "latest";
-
-        # We need these packages in the container, to create the symlinks in `/bin/...`.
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
-  # The daemon container.
-  nixDaemonContainer = {
-    imageFile = nixDaemonImage;
-    image = "local/nix-daemon:latest";
-    # I cannot denote these volumes because they overmount the
-    # shit which is in the image.
-    # TODO: make a systemd service which starts before
-    # that and creates some volumes and inits these from the image.
-    # volumes = [
-    #   "nix-daemon-store:/nix/store"
-    #   "nix-daemon-db:/nix/var/nix/db"
-    #   "nix-daemon-socket:/nix/var/nix/daemon-socket"
-    # ];
-    cmd = [
-      "nix"
-      "daemon"
-    ];
-  };
-
-  # Environment variables for the containers.
-  envs = rec {
-    nix = {
-      IMAGE_OS_DIST = "nixos";
-      NIX_REMOTE = "daemon";
-    };
-
-    alpine = {
-      IMAGE_OS_DIST = "alpine";
-
-      NIX_REMOTE = "daemon";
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
-    "gitlab-runner-cache:/scratch"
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
-  # Common containers settings.
-  virtualisation.containers.storage.settings = {
-    storage = {
-      driver = "overlay";
-      graphroot = "/var/lib/containers/storage";
-      runroot = "/run/containers/storage";
-
-      options.overlay = {
-        mountopt = "nodev,metacopy=on";
-      };
-    };
-  };
-
-  # Common OCI container which should run.
-  virtualisation.oci-containers = {
-    backend = "podman";
-    containers = {
-      nix-daemon-container = nixDaemonContainer;
-    }
-    //
-      # Workaround to add the job images to the registry.
-      lib.concatMapAttrs (name: image: {
-        "${name}-container" = {
-          imageFile = jobImages.${name};
-          image = "${jobImageNames.${name}}:latest";
-          cmd = [ "true" ];
-        };
-      }) jobImages;
-  };
-
-  # Define the Gitlab Runner.
-  services.gitlab-runner = {
-    enable = true;
-
-    settings = {
-      log_level = "info";
-      concurrent = 32;
-      check_interval = 2;
-    };
-
-    gracefulTermination = false;
-
-    services.nix-runner = {
-      description = "Nix Runner (NixOS)";
-      inherit registrationFlags;
-      authenticationTokenConfigFile = "/run/secrets/gitlab-runner/nix-runner-token.env";
-
-      executor = "docker";
-      dockerImage = jobImageNames.default;
-      dockerAllowedImages = [ ];
-      dockerPrivileged = false;
-      requestConcurrency = 4;
-
-      preBuildScript = "${preBuildScript}/bin/gitlab-runner-pre-build-script";
-    };
-  };
-}
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/runner.md b/nixos/modules/services/continuous-integration/gitlab-runner/runner.md
index 01e0fbb522e6..b927bd99e54b 100644
--- a/nixos/modules/services/continuous-integration/gitlab-runner/runner.md
+++ b/nixos/modules/services/continuous-integration/gitlab-runner/runner.md
@@ -10,14 +10,16 @@ configured executors
 The
 [services.gitlab-runner.services](https://search.nixos.org/options?query=services.gitlab-runner.services)
 documents a number of typical setups to configure multiple runners with
-different executors. The [below example](#ex-gitlab-runner-podman) gives a **more elaborate** example how to
+different executors.
+
+The [below example](#ex-gitlab-runner-podman) gives a **more elaborate** example how to
 configure a Gitlab Runner with caching and reasonably good security practices.
 
 ::: {#ex-gitlab-runner-podman .example}
 
 ## Example Gitlab Runner with `podman` and Nix Store Caching
 
-The [example](./runner.nix) configures a Gitlab Runner with the following
+The [VM tested podman-runner](../../../../../nixos/tests/gitlab/runner/podman-runner/default.nix) (a NixOS Module for reuse) configures a Gitlab Runner with the following
 features:
 
 - The executor is `podman` which gives you better additional safety than
@@ -25,48 +27,51 @@ features:
 
 - The following container **images** are built with Nix:
 
-  **For Gitlab Jobs**:
-
-  - an image based on Ubuntu (name: `local/alpine`) with a Nix installation used
-    for job execution (variable `alpineImage`).
-  - an image based on Alpine (name: `local/ubuntu`) with a Nix installation used
-    for job execution (variable `ubuntuImage`).
-  - an image based on Nix (name: `local/nix`) which only comes with `nix`
-    installed. used for job execution (variable `nixImage`).
-
-  **For Setup**
+  **Container Images for Gitlab Jobs**:
+  - `local/alpine`: An image based on Alpine with a Nix installation
+    (variable `alpineImage`).
+  - `local/ubuntu`: An image based on Ubuntu with a Nix installation
+    (variable `ubuntuImage`).
+  - `local/nix`: An image based on Nix which only comes with `nix`
+    installed(variable `nixImage`).
 
-  - an image with (name: `local/nix-daemon-image`) with a Nix daemon which is
+  **Images for VM Setup**:
+  - `local/nix-daemon-image`: An image with with a Nix daemon which is
     used to share the `/nix/store` across jobs (variable `nixDaemonImage`).
+  - `local/podman-daemon-image`: An image with a `podman` running as a daemon which is
+    used to run `podman` inside the above job containers images
+    (variable `podmanDaemonImage`).
 
 - Every job container runs in a `podman` container instance based by default on
   `ubuntuImage`. A pipeline job can override this with `image: local/alpine`.
-
-  - Each job containers will have the `/nix/store` mounted from a container
+  - Each job container will have the `/nix/store` mounted from a container
     `nix-daemon-container` (see registration flags
     `--docker-volumes-from "nix-daemon-container:ro"`).
 
     The `nix-daemon-container` is a single container instance of a
     `nixDaemonImage`. This enables caching of `/nix/store` paths across all jobs
-    in all runners. This makes **the host VM's `/nix/store` independent of the
+    in **all** runners. This makes **the host VM's `/nix/store` independent of the
     Nix store used in the jobs**, which is good.
 
     **Security:** If you don't want this you need multiple `nixDaemonImage`
-    containers for each runner.
+    containers for each registered runner (`gitlab-runner.services.<name>`).
 
-  - The job containers do **not** mount the `podman` socket from the host (NixOS
-    VM) mounted for security reasons.
+  - Each job container will have the `/run/podman/podman.sock` socket mounted from the
+    `podman-daemon-container`.
+
+    The `podman-daemon-container` is a single container of `podmanDaemonImage` which runs
+    `podman` as a daemon. Job containers can use this daemon to spawn nested containers as well (podman-in-podman). **Keep in mind that `bind` mounts are local to the `podman-daemon-container`** and can be be worked around with a `podman volume create <vol>` and manual copy-to/copy-from this volume `<vol>`.
+
+    If you only need to build containers you don't need this feature (`podman-daemon-container`), see below point.
 
-    **Note:**: One can still build container images with `buildah` (stripped
-    `podman` for building images) inside a job which runs `alpineImage`.
+    Container configuration files (`auxRootFiles`) are copied to all containers to
+    ensure `podman` works inside the job containers.
 
-### Prerequisites
+  - The job containers do **not** mount the `podman` socket from the host (NixOS
+    VM) mounted for security reasons.
 
-To make `buildah` (and also `podman`) work inside `local/alpine` and
-`local/unbuntu` one needs some `podman` configuration files to place in `/etc`
-folders in the container images. Get the files with
-`nix run -f ./example/get-podman-config-files.nix` (see
-[script](./example/get-podman-config-files.nix)). which will create a `root`
-folder which is copied in the example into the images.
+    **Note:**: Building container images with `buildah` (stripped
+    `podman` for building images) inside a job which runs `alpineImage`
+    is still possible.
 
 :::
