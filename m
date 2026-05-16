From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTest.gitlab.runner: improvements and refactor
Date: Sat, 16 May 2026 14:36:32 +0000
Message-ID: <520953.patch.f9e5d2d449f8@nixpkgs.nixlore.dev>
In-Reply-To: <520953@nixpkgs.nixlore.dev>
References: <520953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520953/commits/f9e5d2d449f83ffffb60735ab2ce261c9b1878ca
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small refactor and improvements PR in the course of ZHF Zurich

- Fix `docker-network-mode` to not be `host` and not `brdige`.
  default.
- Outsource job images into own file.
- Add dedicated copy-from-image script to copy derivations from the job
  images into the Nix store. Useful for cleaning the `nix-daemon-store`.
- Job images have a also a user `ci` (1000) useful for special jobs.
---
 .../gitlab/runner/podman-runner/default.nix   | 369 +++++++-----------
 .../files/common-root/etc/gitconfig           |  23 ++
 .../podman-runner/files/common-root/etc/group |  21 +
 .../files/common-root/etc/nix/nix.conf        |   4 +
 .../files/common-root/etc/nsswitch.conf       |  11 +
 .../files/common-root/etc/passwd              |  34 ++
 .../runner/podman-runner/files/default.nix    |  33 +-
 .../podman-runner/files/nix-image/etc/group   |  22 ++
 .../files/nix-image/etc/nsswitch.conf         |  11 +
 .../podman-runner/files/nix-image/etc/passwd  |  35 ++
 .../files/ubuntu-image/etc/group              |  39 ++
 .../files/ubuntu-image/etc/passwd             |  19 +
 .../runner/podman-runner/job-images.nix       | 263 +++++++++++++
 .../gitlab/runner/podman-runner/nix-image.nix |   1 -
 .../scripts/copy-to-nix-store.nix             |  54 +++
 .../runner/podman-runner/scripts/init.nix     | 125 ++++++
 .../runner/podman-runner/scripts/prebuild.nix |  24 +-
 17 files changed, 814 insertions(+), 274 deletions(-)
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/gitconfig
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/group
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/nix/nix.conf
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/nsswitch.conf
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/passwd
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/files/nix-image/etc/group
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/files/nix-image/etc/nsswitch.conf
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/files/nix-image/etc/passwd
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/files/ubuntu-image/etc/group
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/files/ubuntu-image/etc/passwd
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/job-images.nix
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/scripts/copy-to-nix-store.nix
 create mode 100644 nixos/tests/gitlab/runner/podman-runner/scripts/init.nix

diff --git a/nixos/tests/gitlab/runner/podman-runner/default.nix b/nixos/tests/gitlab/runner/podman-runner/default.nix
index 885f0d191ae2..375ecfb6b9b0 100644
--- a/nixos/tests/gitlab/runner/podman-runner/default.nix
+++ b/nixos/tests/gitlab/runner/podman-runner/default.nix
@@ -18,6 +18,7 @@
 #      bash -c "export CI_PIPELINE_ID=123456 && gitlab-runner-pre-build-script; echo hello"
 #   ```
 {
+  config,
   lib,
   pkgs,
   ...
@@ -46,45 +47,21 @@ let
     no-prune = "true";
   };
 
-  # This derivation will contain a folder `/etc`
-  files = pkgs.callPackage ./files { };
-  preBuildScript = pkgs.callPackage ./scripts/prebuild.nix { };
-
-  # These derivations are Linked into the job images root dir.
-  bootstrapPkgs = [
-    pkgs.nix
-    # Runtime dependencies of nix.
-    pkgs.gnutar
-    pkgs.gzip
-    pkgs.openssh
-    pkgs.xz
-    pkgs.cacert
-
-    # Other stuff.
-    (lib.hiPrio pkgs.coreutils)
-    (lib.hiPrio pkgs.findutils)
-    pkgs.openssh
-    pkgs.bashInteractive
-    (lib.hiPrio pkgs.git)
-    pkgs.cachix
-
-    pkgs.just
-    pkgs.podman # For nested containers.
-
-    preBuildScript
-
-    files.containers
-    files.nixConfig
-  ];
-
-  # All these packages are added to the Nix daemon.
-  nixStorePkgs = bootstrapPkgs ++ [
-    # These files
-    files.basicRoot
-    files.fakeNixpkgs
-  ];
+  # Some scripts we use.
+  updateNixStoreVolume = pkgs.callPackage ./scripts/copy-to-nix-store.nix {
+    image = nixDaemonImage.imageName + ":" + nixDaemonImage.imageTag;
+    imageDrv = nixDaemonImage;
+  };
 
-  toEnvList = envs: lib.mapAttrsToList (k: v: "${k}=${v}") envs;
+  # These derivations are symlinked into the job images root dir.
+  jobImgs = import ./job-images.nix {
+    inherit
+      lib
+      pkgs
+      noPruneLabels
+      imageNames
+      ;
+  };
 
   # This is the Nix base image used for the Nix Daemon.
   # The build script for the nixos/nix image is vendored due to Hydra limitations.
@@ -98,50 +75,58 @@ let
         (pkgs.fetchFromGitHub {
           owner = "NixOS";
           repo = "nix";
-          rev = "2.32.4";
+          rev = "2.34.7";
           hash = "sha256-8QYnRyGOTm3h/Dp8I6HCmQzlO7C009Odqyp28pTWgcY=";
         })
         + "/docker.nix"
       );
 
-  nixImageBase =
-    nixConf:
-    pkgs.callPackage nixImageBaseFn {
-      name = "local/nix-base";
-      tag = "latest";
+  nixDaemonImageBase = pkgs.callPackage nixImageBaseFn {
+    name = "local/nix-base";
+    tag = "latest";
 
-      bundleNixpkgs = false;
-      maxLayers = 2;
+    bundleNixpkgs = false;
+    maxLayers = 2;
 
-      # You can add here a user with uid,gid,uname,gname etc.
-      # We are using root.
+    nixConf = {
+      cores = "0";
+      experimental-features = [
+        "nix-command"
+        "flakes"
+      ];
 
-      extraPkgs = nixStorePkgs;
+      # TODO: Make here a signing key.
+      # secret-key-files = [ config.sops.secrets.nix-store-signing-key.path ];
 
-      nixConf = {
-        cores = "0";
-        experimental-features = [
-          "nix-command"
-          "flakes"
-        ];
-      }
-      // nixConf;
+      min-free = "1G"; # Triggers garbage collection.
+      max-free = "100G"; # Stops garbage collection at 100G free space.
+
+      # Reduce disk usage by discarding old derivations/outputs
+      # keep-derivations = false;
+      # keep-outputs = false;
     };
+  };
 
   # This is the daemon image which provides the store
   # as volumes.
   nixDaemonImage = pkgs.dockerTools.buildLayeredImage {
-    fromImage = nixImageBase {
-      min-free = "1G"; # Triggers garbage collection.
-      max-free = "10G"; # Stops garbage collection at 10G free space.
-
-      # Reduce disk usage by discarding old derivations/outputs
-      keep-derivations = false;
-      keep-outputs = false;
-    };
+    fromImage = nixDaemonImageBase;
     name = "local/nix-daemon";
     tag = "latest";
 
+    fakeRootCommands =
+      # bash
+      ''
+        # Add all store paths and make them GC roots, so we dont loose them.
+        # NOTE: Cannot add it to `extraPkgs` cause of the profile
+        #       which uses `buildEnv` which collides.
+         mkdir -p nix/var/nix/gcroots/additional-pkgs
+         ${lib.concatMapStringsSep "\n" (pkg: ''
+           echo "Adding package '${pkg}'"
+           ln -fs "${pkg}" "nix/var/nix/gcroots/additional-pkgs/"
+         '') jobImgs.allStoreDrv}
+      '';
+
     config = {
       Volumes = {
         "/nix/store" = { };
@@ -180,120 +165,6 @@ let
       };
     };
 
-  jobImages =
-    let
-      extraCommands = ''
-        set -eu
-        # Set missing Nix directories.
-        mkdir -p -m 0755 nix/var/log/nix/drvs
-        mkdir -p -m 0755 nix/var/nix/{gcroots,profiles,temproots,userpool}
-        mkdir -p -m 1777 nix/var/nix/{gcroots,profiles}/per-user
-        mkdir -p -m 0755 nix/var/nix/profiles/per-user/root
-
-        # Need a HOME.
-        mkdir -vp root
-        mkdir -p -m 0700 root/.nix-defexpr
-      '';
-    in
-    {
-      # The Nix image.
-      # Similar to https://github.com/nix-community/docker-nixpkgs/blob/main/images/nix/default.nix.
-      nix = pkgs.dockerTools.buildLayeredImage {
-        name = imageNames.nix;
-        tag = "latest";
-
-        extraCommands = extraCommands + ''
-          set -eu
-          # For `/usr/bin/env`.
-          mkdir -p usr && ln -s ../bin usr/bin
-        '';
-
-        contents = bootstrapPkgs ++ [ files.basicRoot ];
-        # No store paths are copied into. We provide them by mounting the
-        # /nix/store.
-        includeStorePaths = false;
-
-        config = {
-          Labels = noPruneLabels;
-          Env = toEnvList envs.nix;
-        };
-        maxLayers = 2;
-      };
-
-      # This is the analog image to `local/nix` but Alpine based.
-      alpine =
-        let
-          # Update with:
-          # ```shell
-          # nix run "github:nixos/nixpkgs/nixos-unstable#nix-prefetch-docker" -- --image-name alpine --image-tag latest
-          # ```
-          alpineBase = pkgs.dockerTools.pullImage {
-            imageName = "alpine";
-            imageDigest = "sha256:beefdbd8a1da6d2915566fde36db9db0b524eb737fc57cd1367effd16dc0d06d";
-            sha256 = "0gf7wbjp37zbni3pz8vdgq1mss6mz69wynms0gqhq7lsxfmg9xj9";
-            finalImageName = "alpine";
-            finalImageTag = "latest";
-          };
-        in
-        (pkgs.dockerTools.buildLayeredImage {
-          fromImage = alpineBase;
-          name = imageNames.alpine;
-          tag = "latest";
-
-          inherit extraCommands;
-
-          contents = bootstrapPkgs;
-          # No store paths are copied into. We provide them by mounting the
-          # /nix/store.
-          includeStorePaths = false;
-
-          config = {
-            Labels = noPruneLabels;
-            Env = toEnvList envs.nix;
-          };
-
-          # Only if `build buildLayeredImage`.
-          maxLayers = 3;
-        });
-
-      # This is the analog image to `local/nix` but Ubuntu based.
-      ubuntu =
-        let
-          # Update with:
-          # ```shell
-          # nix run "github:nixos/nixpkgs/nixos-unstable#nix-prefetch-docker" -- \
-          #   --image-name ubuntu --image-tag latest
-          # ```
-          ubuntuBase = pkgs.dockerTools.pullImage {
-            imageName = "ubuntu";
-            imageDigest = "sha256:1e622c5f073b4f6bfad6632f2616c7f59ef256e96fe78bf6a595d1dc4376ac02";
-            hash = "sha256-aC8SgxdcMSaaU89YMr/uwE022Yqey2frmeZqr+L1xEU=";
-            finalImageName = "ubuntu";
-            finalImageTag = "latest";
-          };
-        in
-        (pkgs.dockerTools.buildLayeredImage {
-          fromImage = ubuntuBase;
-          name = imageNames.ubuntu;
-          tag = "latest";
-
-          inherit extraCommands;
-
-          contents = bootstrapPkgs;
-          # No store paths are copied into. We provide them by mounting the
-          # /nix/store.
-          includeStorePaths = false;
-
-          config = {
-            Labels = noPruneLabels;
-            Env = toEnvList envs.ubuntu;
-          };
-
-          # Only if `build buildLayeredImage`.
-          maxLayers = 3;
-        });
-    };
-
   nixDaemonContainer = {
     imageFile = nixDaemonImage;
     image = "local/nix-daemon:latest";
@@ -302,6 +173,8 @@ let
       "nix-daemon-store:/nix/store"
       "nix-daemon-db:/nix/var/nix/db"
       "nix-daemon-socket:/nix/var/nix/daemon-socket"
+      # TODO: Add signing key.
+      # "${config.sops.secrets.nix-store-signing-key.path}:${config.sops.secrets.nix-store-signing-key.path}:ro"
     ];
     cmd = [
       "nix"
@@ -330,42 +203,6 @@ let
     ];
   };
 
-  # Environment variables for all job containers.
-  envs = rec {
-    common = {
-      # Access to the nix daemon.
-      NIX_REMOTE = "daemon";
-      # Access to podman.
-      CONTAINER_HOST = "unix:///run/podman/podman.sock";
-
-      USER = "root";
-      PATH = "/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/bin:/sbin:/usr/bin:/usr/sbin";
-
-      SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
-      NIX_SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
-
-      # For shells, source this file.
-      ENV = "${pkgs.nix}/etc/profile.d/nix-daemon.sh";
-      BASH_ENV = "${pkgs.nix}/etc/profile.d/nix-daemon.sh";
-
-      # Make a fake nixpkgs which throws when using
-      # `nix repl -f <nixpkgs>` for example.
-      NIX_PATH = "nixpkgs=${files.fakeNixpkgs}";
-    };
-
-    nix = common // {
-      IMAGE_OS_DIST = "nix";
-    };
-
-    alpine = common // {
-      IMAGE_OS_DIST = "alpine";
-    };
-
-    ubuntu = common // {
-      IMAGE_OS_DIST = "ubuntu";
-    };
-  };
-
   registrationFlags = [
     "--docker-volumes"
     "gitlab-runner-scratch:/scratch"
@@ -386,34 +223,61 @@ let
     "unix:///var/run/podman/podman.sock"
 
     "--docker-network-mode"
-    "host"
+    "bridge"
   ];
 
+  # Define the containers for the jobs.
+  # This is a trick to add the job images to the registry.
+  # TODO: Can this be done better?
+  # On `nix` also make the scratch directory world readable.
+  jobContainers = (
+    lib.concatMapAttrs (name: image: {
+      "${name}-container" = {
+        imageFile = jobImgs.images.${name};
+        image = "${imageNames.${name}}:latest";
+
+        extraOptions = [
+          "--volumes-from"
+          "nix-daemon-container:ro"
+        ];
+
+        dependsOn = [ "nix-daemon-container" ];
+        cmd = [ "true" ];
+      }
+      // (lib.optionalAttrs (name == "nix") {
+        volumes = [ "gitlab-runner-scratch:/scratch" ];
+        cmd = [
+          "chmod"
+          "777"
+          "/scratch"
+        ];
+      });
+    }) jobImgs.images
+  );
+
+  # Do not restart systemd service for the job images.
+  # Otherwise they get readded always.
+  modifiedJobServices = lib.concatMapAttrs (
+    name: image:
+    let
+      serviceName = config.virtualisation.oci-containers.containers."${name}-container".serviceName;
+    in
+    {
+      "${serviceName}".serviceConfig = {
+        Restart = lib.mkForce "no";
+      };
+    }
+  ) jobImgs.images;
 in
 {
   imports = [ ./virtualization.nix ];
 
   virtualisation.oci-containers = {
     backend = "podman";
-
-    containers = {
+    containers = jobContainers // {
       nix-daemon-container = nixDaemonContainer;
       podman-daemon-container = podmanDaemonContainer;
-    }
-    //
-      # Workaround to add the job images to the registry.
-      (lib.concatMapAttrs (name: image: {
-        "${name}-container" = {
-          imageFile = jobImages.${name};
-          image = "${imageNames.${name}}:latest";
-          extraOptions = [
-            "--volumes-from"
-            "nix-daemon-container:ro"
-          ];
-          dependsOn = [ "nix-daemon-container" ];
-          cmd = [ "true" ];
-        };
-      }) jobImages);
+    };
   };
 
   # Define the Gitlab Runner.
@@ -430,6 +294,43 @@ in
     dockerPrivileged = false;
     requestConcurrency = 4;
 
-    preBuildScript = "${preBuildScript}/bin/gitlab-runner-pre-build-script";
+    preBuildScript = "${lib.getExe jobImgs.preBuildScript}";
+  };
+
+  systemd.services = modifiedJobServices // {
+    # Update Nix store in the daemon service.
+    # The job images do not contain any actual store paths and are very small.
+    # We add `allStoreDrvs` to the nix store volume `nix-daemon-store` of the
+    # `nixDaemonImageBase` to make everything available on the job images
+    # (they mount `nix-daemon-store`).
+    # But when you delete the volume for cleanup or space reasons, this
+    # service initializes the store correctly again.
+    # Note: Podman, when starting the `nix-daemon-container`, copies all `/nix/store` paths
+    # from the image to the `nix-daemon-store` volume before running it.
+    update-nix-daemon-store = {
+      description = "update-nix-daemon-store";
+      restartIfChanged = true;
+      wantedBy = [ "multi-user.target" ];
+
+      # Ensure that the bootstrap is restarted when `nix-daemon-container` is.
+      partOf = [ "podman-nix-daemon-container.service" ];
+
+      script = ''
+        ${lib.getExe updateNixStoreVolume}
+      '';
+
+      serviceConfig = {
+        Type = "oneshot";
+        SupplementaryGroups = "podman";
+        User = "root";
+        StandardOutput = "journal";
+        StandardError = "journal";
+      };
+    };
+
+    # Start 'nix-daemon-container' after the update of the volume.
+    podman-nix-daemon-container.after = [ "update-nix-daemon-store.service" ];
+    # Start Runner after nix-daemon-container.
+    gitlab-runner.after = [ "podman-nix-daemon-container.service" ];
   };
 }
diff --git a/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/gitconfig b/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/gitconfig
new file mode 100644
index 000000000000..1ec9be01ca85
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/gitconfig
@@ -0,0 +1,23 @@
+[core]
+    ignorecase = false
+    autocrlf = false
+    symlinks = true
+    longpaths = true
+    abbrev = 10
+    fsmonitor = false
+[filter "lfs"]
+    process = git-lfs filter-process
+    required = true
+    clean = git-lfs clean -- %f
+    smudge = git-lfs smudge -- %f
+[user]
+    name = "CI"
+    email = "ci@datascience.ch"
+[init]
+    defaultBranch = main
+[push]
+    autoSetupRemote = true
+[safe]
+	directory = *
+[status]
+    showUntrackedFiles = all
diff --git a/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/group b/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/group
new file mode 100644
index 000000000000..162f79fd7086
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/group
@@ -0,0 +1,21 @@
+root:x:0:
+wheel:x:1:
+kmem:x:2:
+tty:x:3:
+messagebus:x:4:
+disk:x:6:
+audio:x:17:
+floppy:x:18:
+uucp:x:19:
+lp:x:20:
+cdrom:x:24:
+tape:x:25:
+video:x:26:
+dialout:x:27:
+utmp:x:29:
+adm:x:55:
+keys:x:96:
+users:x:100:
+input:x:174:
+nixbld:x:30000:nixbld1,nixbld10,nixbld11,nixbld12,nixbld13,nixbld14,nixbld15,nixbld16,nixbld17,nixbld18,nixbld19,nixbld2,nixbld20,nixbld21,nixbld22,nixbld23,nixbld24,nixbld25,nixbld26,nixbld27,nixbld28,nixbld29,nixbld3,nixbld30,nixbld31,nixbld32,nixbld4,nixbld5,nixbld6,nixbld7,nixbld8,nixbld9
+nogroup:x:65534:
diff --git a/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/nix/nix.conf b/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/nix/nix.conf
new file mode 100644
index 000000000000..01ff7ef64fcf
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/nix/nix.conf
@@ -0,0 +1,4 @@
+accept-flake-config = true
+experimental-features = nix-command flakes
+max-jobs = auto
+extra-trusted-users = ci
diff --git a/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/nsswitch.conf b/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/nsswitch.conf
new file mode 100644
index 000000000000..59a21416fd8f
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/nsswitch.conf
@@ -0,0 +1,11 @@
+passwd:    files mymachines systemd
+group:     files mymachines systemd
+shadow:    files
+
+hosts:     files mymachines dns myhostname
+networks:  files
+
+ethers:    files
+services:  files
+protocols: files
+rpc:       files
diff --git a/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/passwd b/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/passwd
new file mode 100644
index 000000000000..006b53f7bf82
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/files/common-root/etc/passwd
@@ -0,0 +1,34 @@
+root:x:0:0:System administrator:/root:/bin/bash
+nixbld1:x:30001:30000:Nix build user 1:/var/empty:/run/current-system/sw/bin/nologin
+nixbld2:x:30002:30000:Nix build user 2:/var/empty:/run/current-system/sw/bin/nologin
+nixbld3:x:30003:30000:Nix build user 3:/var/empty:/run/current-system/sw/bin/nologin
+nixbld4:x:30004:30000:Nix build user 4:/var/empty:/run/current-system/sw/bin/nologin
+nixbld5:x:30005:30000:Nix build user 5:/var/empty:/run/current-system/sw/bin/nologin
+nixbld6:x:30006:30000:Nix build user 6:/var/empty:/run/current-system/sw/bin/nologin
+nixbld7:x:30007:30000:Nix build user 7:/var/empty:/run/current-system/sw/bin/nologin
+nixbld8:x:30008:30000:Nix build user 8:/var/empty:/run/current-system/sw/bin/nologin
+nixbld9:x:30009:30000:Nix build user 9:/var/empty:/run/current-system/sw/bin/nologin
+nixbld10:x:30010:30000:Nix build user 10:/var/empty:/run/current-system/sw/bin/nologin
+nixbld11:x:30011:30000:Nix build user 11:/var/empty:/run/current-system/sw/bin/nologin
+nixbld12:x:30012:30000:Nix build user 12:/var/empty:/run/current-system/sw/bin/nologin
+nixbld13:x:30013:30000:Nix build user 13:/var/empty:/run/current-system/sw/bin/nologin
+nixbld14:x:30014:30000:Nix build user 14:/var/empty:/run/current-system/sw/bin/nologin
+nixbld15:x:30015:30000:Nix build user 15:/var/empty:/run/current-system/sw/bin/nologin
+nixbld16:x:30016:30000:Nix build user 16:/var/empty:/run/current-system/sw/bin/nologin
+nixbld17:x:30017:30000:Nix build user 17:/var/empty:/run/current-system/sw/bin/nologin
+nixbld18:x:30018:30000:Nix build user 18:/var/empty:/run/current-system/sw/bin/nologin
+nixbld19:x:30019:30000:Nix build user 19:/var/empty:/run/current-system/sw/bin/nologin
+nixbld20:x:30020:30000:Nix build user 20:/var/empty:/run/current-system/sw/bin/nologin
+nixbld21:x:30021:30000:Nix build user 21:/var/empty:/run/current-system/sw/bin/nologin
+nixbld22:x:30022:30000:Nix build user 22:/var/empty:/run/current-system/sw/bin/nologin
+nixbld23:x:30023:30000:Nix build user 23:/var/empty:/run/current-system/sw/bin/nologin
+nixbld24:x:30024:30000:Nix build user 24:/var/empty:/run/current-system/sw/bin/nologin
+nixbld25:x:30025:30000:Nix build user 25:/var/empty:/run/current-system/sw/bin/nologin
+nixbld26:x:30026:30000:Nix build user 26:/var/empty:/run/current-system/sw/bin/nologin
+nixbld27:x:30027:30000:Nix build user 27:/var/empty:/run/current-system/sw/bin/nologin
+nixbld28:x:30028:30000:Nix build user 28:/var/empty:/run/current-system/sw/bin/nologin
+nixbld29:x:30029:30000:Nix build user 29:/var/empty:/run/current-system/sw/bin/nologin
+nixbld30:x:30030:30000:Nix build user 30:/var/empty:/run/current-system/sw/bin/nologin
+nixbld31:x:30031:30000:Nix build user 31:/var/empty:/run/current-system/sw/bin/nologin
+nixbld32:x:30032:30000:Nix build user 32:/var/empty:/run/current-system/sw/bin/nologin
+nobody:x:65534:65534:Unprivileged account (don't use!):/var/empty:/run/current-system/sw/bin/nologin
diff --git a/nixos/tests/gitlab/runner/podman-runner/files/default.nix b/nixos/tests/gitlab/runner/podman-runner/files/default.nix
index e791ae42367f..14fc724c333d 100644
--- a/nixos/tests/gitlab/runner/podman-runner/files/default.nix
+++ b/nixos/tests/gitlab/runner/podman-runner/files/default.nix
@@ -1,20 +1,3 @@
-# Specific files for the job images.
-#
-# - `basicRoot`: Some basic root files for the `jobImages.nix`.
-# - `fakeNixpkgs`: A fake Nixpkg directory which is set as `NIX_PATH=nixpkgs:<path>`
-#                  which throws on load.
-# - `nixConfig`: The Nix config with some options.
-# - `containers`:
-#   These are some files which are copied to the job images needed for
-#   `buildah` (`podman`):
-#
-#   ```bash
-#   podman create --name temp-buildah quay.io/buildah/stable:latest
-#   podman cp temp-buildah:/etc/containers ./etc/
-#   find ./etc -type d -empty -delete
-#   podman container rm temp-buildah
-#```
-#
 { pkgs, ... }:
 let
 
@@ -30,17 +13,9 @@ let
     };
 in
 {
-  basicRoot = mkDrv "basic-root-files" ./basicRoot;
+  commonRoot = mkDrv "common-root-files" ./common-root;
   containers = mkDrv "containers-files" ./containers;
-  fakeNixpkgs = mkDrv "fake-nixpkgs" ./fake-nixpkgs;
-
-  nixConfig = pkgs.writeTextFile {
-    name = "nix.conf";
-    destination = "/etc/nix/nix.conf";
-    text = ''
-      accept-flake-config = true
-      experimental-features = nix-command flakes
-      max-jobs = auto
-    '';
-  };
+  nixImage = mkDrv "nix-image-files" ./nix-image;
+  ubuntuImage = mkDrv "ubuntu-image-files" ./ubuntu-image;
+  fakeNixpkgs = mkDrv "fake-nixpkgs-files" ./fake-nixpkgs;
 }
diff --git a/nixos/tests/gitlab/runner/podman-runner/files/nix-image/etc/group b/nixos/tests/gitlab/runner/podman-runner/files/nix-image/etc/group
new file mode 100644
index 000000000000..436c084231c5
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/files/nix-image/etc/group
@@ -0,0 +1,22 @@
+root:x:0:
+wheel:x:1:
+kmem:x:2:
+tty:x:3:
+messagebus:x:4:
+disk:x:6:
+audio:x:17:
+floppy:x:18:
+uucp:x:19:
+lp:x:20:
+cdrom:x:24:
+tape:x:25:
+video:x:26:
+dialout:x:27:
+utmp:x:29:
+adm:x:55:
+keys:x:96:
+users:x:100:
+input:x:174:
+nixbld:x:30000:nixbld1,nixbld10,nixbld11,nixbld12,nixbld13,nixbld14,nixbld15,nixbld16,nixbld17,nixbld18,nixbld19,nixbld2,nixbld20,nixbld21,nixbld22,nixbld23,nixbld24,nixbld25,nixbld26,nixbld27,nixbld28,nixbld29,nixbld3,nixbld30,nixbld31,nixbld32,nixbld4,nixbld5,nixbld6,nixbld7,nixbld8,nixbld9
+nogroup:x:65534:
+ci:x:1000:
diff --git a/nixos/tests/gitlab/runner/podman-runner/files/nix-image/etc/nsswitch.conf b/nixos/tests/gitlab/runner/podman-runner/files/nix-image/etc/nsswitch.conf
new file mode 100644
index 000000000000..59a21416fd8f
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/files/nix-image/etc/nsswitch.conf
@@ -0,0 +1,11 @@
+passwd:    files mymachines systemd
+group:     files mymachines systemd
+shadow:    files
+
+hosts:     files mymachines dns myhostname
+networks:  files
+
+ethers:    files
+services:  files
+protocols: files
+rpc:       files
diff --git a/nixos/tests/gitlab/runner/podman-runner/files/nix-image/etc/passwd b/nixos/tests/gitlab/runner/podman-runner/files/nix-image/etc/passwd
new file mode 100644
index 000000000000..4686812f368d
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/files/nix-image/etc/passwd
@@ -0,0 +1,35 @@
+root:x:0:0:System administrator:/root:/bin/bash
+nixbld1:x:30001:30000:Nix build user 1:/var/empty:/run/current-system/sw/bin/nologin
+nixbld2:x:30002:30000:Nix build user 2:/var/empty:/run/current-system/sw/bin/nologin
+nixbld3:x:30003:30000:Nix build user 3:/var/empty:/run/current-system/sw/bin/nologin
+nixbld4:x:30004:30000:Nix build user 4:/var/empty:/run/current-system/sw/bin/nologin
+nixbld5:x:30005:30000:Nix build user 5:/var/empty:/run/current-system/sw/bin/nologin
+nixbld6:x:30006:30000:Nix build user 6:/var/empty:/run/current-system/sw/bin/nologin
+nixbld7:x:30007:30000:Nix build user 7:/var/empty:/run/current-system/sw/bin/nologin
+nixbld8:x:30008:30000:Nix build user 8:/var/empty:/run/current-system/sw/bin/nologin
+nixbld9:x:30009:30000:Nix build user 9:/var/empty:/run/current-system/sw/bin/nologin
+nixbld10:x:30010:30000:Nix build user 10:/var/empty:/run/current-system/sw/bin/nologin
+nixbld11:x:30011:30000:Nix build user 11:/var/empty:/run/current-system/sw/bin/nologin
+nixbld12:x:30012:30000:Nix build user 12:/var/empty:/run/current-system/sw/bin/nologin
+nixbld13:x:30013:30000:Nix build user 13:/var/empty:/run/current-system/sw/bin/nologin
+nixbld14:x:30014:30000:Nix build user 14:/var/empty:/run/current-system/sw/bin/nologin
+nixbld15:x:30015:30000:Nix build user 15:/var/empty:/run/current-system/sw/bin/nologin
+nixbld16:x:30016:30000:Nix build user 16:/var/empty:/run/current-system/sw/bin/nologin
+nixbld17:x:30017:30000:Nix build user 17:/var/empty:/run/current-system/sw/bin/nologin
+nixbld18:x:30018:30000:Nix build user 18:/var/empty:/run/current-system/sw/bin/nologin
+nixbld19:x:30019:30000:Nix build user 19:/var/empty:/run/current-system/sw/bin/nologin
+nixbld20:x:30020:30000:Nix build user 20:/var/empty:/run/current-system/sw/bin/nologin
+nixbld21:x:30021:30000:Nix build user 21:/var/empty:/run/current-system/sw/bin/nologin
+nixbld22:x:30022:30000:Nix build user 22:/var/empty:/run/current-system/sw/bin/nologin
+nixbld23:x:30023:30000:Nix build user 23:/var/empty:/run/current-system/sw/bin/nologin
+nixbld24:x:30024:30000:Nix build user 24:/var/empty:/run/current-system/sw/bin/nologin
+nixbld25:x:30025:30000:Nix build user 25:/var/empty:/run/current-system/sw/bin/nologin
+nixbld26:x:30026:30000:Nix build user 26:/var/empty:/run/current-system/sw/bin/nologin
+nixbld27:x:30027:30000:Nix build user 27:/var/empty:/run/current-system/sw/bin/nologin
+nixbld28:x:30028:30000:Nix build user 28:/var/empty:/run/current-system/sw/bin/nologin
+nixbld29:x:30029:30000:Nix build user 29:/var/empty:/run/current-system/sw/bin/nologin
+nixbld30:x:30030:30000:Nix build user 30:/var/empty:/run/current-system/sw/bin/nologin
+nixbld31:x:30031:30000:Nix build user 31:/var/empty:/run/current-system/sw/bin/nologin
+nixbld32:x:30032:30000:Nix build user 32:/var/empty:/run/current-system/sw/bin/nologin
+nobody:x:65534:65534:Unprivileged account (don't use!):/var/empty:/run/current-system/sw/bin/nologin
+ci:x:1000:1000:CI User:/home/ci:/bin/bash
diff --git a/nixos/tests/gitlab/runner/podman-runner/files/ubuntu-image/etc/group b/nixos/tests/gitlab/runner/podman-runner/files/ubuntu-image/etc/group
new file mode 100644
index 000000000000..d1e22453038f
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/files/ubuntu-image/etc/group
@@ -0,0 +1,39 @@
+root:x:0:
+daemon:x:1:
+bin:x:2:
+sys:x:3:
+adm:x:4:ci
+tty:x:5:
+disk:x:6:
+lp:x:7:
+mail:x:8:
+news:x:9:
+uucp:x:10:
+man:x:12:
+proxy:x:13:
+kmem:x:15:
+dialout:x:20:ci
+fax:x:21:
+voice:x:22:
+cdrom:x:24:ci
+floppy:x:25:ci
+tape:x:26:
+sudo:x:27:ci
+audio:x:29:ci
+dip:x:30:ci
+www-data:x:33:
+backup:x:34:
+operator:x:37:
+list:x:38:
+irc:x:39:
+src:x:40:
+shadow:x:42:
+utmp:x:43:
+video:x:44:ci
+sasl:x:45:
+plugdev:x:46:ci
+staff:x:50:
+games:x:60:
+users:x:100:
+nogroup:x:65534:
+ci:x:1000:
diff --git a/nixos/tests/gitlab/runner/podman-runner/files/ubuntu-image/etc/passwd b/nixos/tests/gitlab/runner/podman-runner/files/ubuntu-image/etc/passwd
new file mode 100644
index 000000000000..15c75f578e5f
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/files/ubuntu-image/etc/passwd
@@ -0,0 +1,19 @@
+root:x:0:0:root:/root:/bin/bash
+daemon:x:1:1:daemon:/usr/sbin:/usr/sbin/nologin
+bin:x:2:2:bin:/bin:/usr/sbin/nologin
+sys:x:3:3:sys:/dev:/usr/sbin/nologin
+sync:x:4:65534:sync:/bin:/bin/sync
+games:x:5:60:games:/usr/games:/usr/sbin/nologin
+man:x:6:12:man:/var/cache/man:/usr/sbin/nologin
+lp:x:7:7:lp:/var/spool/lpd:/usr/sbin/nologin
+mail:x:8:8:mail:/var/mail:/usr/sbin/nologin
+news:x:9:9:news:/var/spool/news:/usr/sbin/nologin
+uucp:x:10:10:uucp:/var/spool/uucp:/usr/sbin/nologin
+proxy:x:13:13:proxy:/bin:/usr/sbin/nologin
+www-data:x:33:33:www-data:/var/www:/usr/sbin/nologin
+backup:x:34:34:backup:/var/backups:/usr/sbin/nologin
+list:x:38:38:Mailing List Manager:/var/list:/usr/sbin/nologin
+irc:x:39:39:ircd:/run/ircd:/usr/sbin/nologin
+_apt:x:42:65534::/nonexistent:/usr/sbin/nologin
+nobody:x:65534:65534:nobody:/nonexistent:/usr/sbin/nologin
+ci:x:1000:1000:CI User:/home/ci:/bin/bash
diff --git a/nixos/tests/gitlab/runner/podman-runner/job-images.nix b/nixos/tests/gitlab/runner/podman-runner/job-images.nix
new file mode 100644
index 000000000000..0313c40c1567
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/job-images.nix
@@ -0,0 +1,263 @@
+{
+  lib,
+  pkgs,
+  noPruneLabels,
+  imageNames,
+}:
+let
+  # This derivation will contain a folder `/etc`
+  files = pkgs.callPackage ./files { };
+  initScripts = pkgs.callPackage ./scripts/init.nix { };
+  preBuildScript = pkgs.callPackage ./scripts/prebuild.nix {
+    profileScript = initScripts.profile;
+  };
+
+  toEnvList = envs: lib.mapAttrsToList (k: v: "${k}=${v}") envs;
+
+  jobImagePkgs = [
+    pkgs.nix
+    pkgs.bash
+    # Runtime dependencies of nix. (why I need to add these is not clear.)
+    pkgs.gnutar
+    pkgs.gzip
+    pkgs.openssh
+    pkgs.xz
+    pkgs.cacert
+
+    # Other stuff.
+    (lib.hiPrio pkgs.coreutils)
+    (lib.hiPrio pkgs.findutils)
+    pkgs.openssh
+    pkgs.bashInteractive
+    (lib.hiPrio pkgs.git)
+    pkgs.cachix
+
+    pkgs.just
+    pkgs.podman # For nested containers.
+    pkgs.gnugrep # Gitlab Runner somehow needs this before prebuild script (?)
+
+    preBuildScript
+
+    files.containers
+    files.commonRoot
+  ];
+
+  extraCommands =
+    # bash
+    ''
+      set -eu -o pipefail
+      # All created directories belong to root.
+
+      # Set missing Nix directories.
+      mkdir -p -m 0755 nix/var/log/nix/drvs
+      mkdir -p -m 0755 nix/var/nix/{gcroots,profiles,temproots,userpool}
+      mkdir -p -m 1777 nix/var/nix/{gcroots,profiles}/per-user
+      mkdir -p -m 0755 nix/var/nix/profiles/per-user/root
+
+
+      # Need a temporary dir.
+      mkdir -p -m 1777 tmp
+
+      # Root User
+      mkdir -p root
+      mkdir -p \
+          root/.config/nix \
+          root/.local/state \
+          root/.local/share \
+          root/.cache
+
+      # Need a home dir.
+      mkdir -p -m 0755 home
+
+      # Copy some files from the store to make them writable.
+      # - The passwd/group/nsswitch files from the /nix/store
+      #   as podman otherwise has troubles with changing stuff
+      #   and overmounting.
+      #   Podman Error: creating temporary passwd file for container ...
+      #          container open /var/lib/containers/storage/overlay/.../merged/nix/#        store/h95gjpn0n006pp5s9dkpdin386jbpv4p-basic-root-files/etc/group:
+      #          no such file or directory
+      # - We need to allow modification of nix config for cachix as
+      #   otherwise it is linked to the read only file in the store.
+      filesToMakeWritable=(
+        "etc/passwd" "etc/group" "etc/nsswitch.conf",
+        "etc/nix/nix.conf"
+      )
+      for f in "''${filesToMakeWritable[@]}"; do
+        if [ -L "$f" ]; then
+          cp --no-preserve=all --remove-destination "$(readlink -f $f)" "$f"
+        fi
+      done
+    '';
+
+  fakeRootCommands =
+    # bash
+    ''
+      # Create home.
+      mkdir -p home/ci
+
+      # Create XDG dirs.
+      mkdir -p \
+          home/ci/.config/nix \
+          home/ci/.local/state \
+          home/ci/.local/share \
+          home/ci/.cache
+
+      chown -R 1000:1000 home
+    '';
+
+  wrapWithStore =
+    builder: attrs:
+    let
+      inner = builder attrs;
+      innerFull = builder (attrs // { includeStorePaths = true; });
+      res = inner.overrideAttrs (
+        f: p: {
+          # Some special attributes for separate inspection.
+          passthru = {
+            buildFull = innerFull;
+            profileScript = initScripts.profile;
+            entrypointScript = initScripts.entrypointScript;
+          };
+        }
+      );
+    in
+    res;
+
+  getFileInBase =
+    imgConf: file:
+    pkgs.writeShellScriptBin "get-file" ''
+      ${lib.getExe pkgs.podman} run "${imgConf.imageName}@${imgConf.imageDigest}" \
+      cat "${file}"
+    '';
+
+  envs = rec {
+    common = {
+      # Access to the nix daemon.
+      NIX_REMOTE = "daemon";
+
+      # Access to containerized podman.
+      CONTAINER_HOST = "unix:///run/podman/podman.sock";
+
+      PATH = "/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/bin:/sbin:/usr/bin:/usr/sbin";
+
+      SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
+      NIX_SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
+
+      # Make a fake nixpkgs which throws when using
+      # `nix repl -f <nixpkgs>` for example.
+      NIX_PATH = "nixpkgs=${files.fakeNixpkgs}";
+    };
+
+    nix = common // {
+      IMAGE_OS_DIST = "nix";
+    };
+
+    ubuntu = common // {
+      IMAGE_OS_DIST = "ubuntu";
+    };
+  };
+
+  mkStubDrv =
+    pkg:
+    pkgs.writeShellApplication {
+      name = "stub-${pkg.name}";
+      runtimeInputs = [ pkg ];
+      text = "echo 'Only a depend. stub for ${pkg}'";
+    };
+
+in
+{
+  inherit preBuildScript;
+
+  # All these packages are added to the Nix daemon.
+  # which will end up in a `nix-daemon-store` volume.
+  # The derivations which are taken out from the images
+  # must be added here.
+  allStoreDrv = jobImagePkgs ++ [
+    files.fakeNixpkgs
+    (mkStubDrv files.nixImage)
+    (mkStubDrv files.ubuntuImage)
+
+    initScripts.profile
+    initScripts.entrypoint
+  ];
+
+  images = {
+    # The Nix image.
+    nix = wrapWithStore pkgs.dockerTools.buildLayeredImage {
+      name = imageNames.nix;
+      tag = "latest";
+
+      extraCommands = extraCommands + ''
+        set -eu -o pipefail
+        # For `/usr/bin/env`.
+        mkdir -p usr && ln -s ../bin usr/bin
+      '';
+
+      inherit fakeRootCommands;
+
+      contents = jobImagePkgs ++ [ files.nixImage ];
+      # No store paths are copied into. We provide them by mounting the
+      # /nix/store.
+      includeStorePaths = false;
+
+      config = {
+        Labels = noPruneLabels;
+        Env = toEnvList envs.nix;
+        Entrypoint = [ "${lib.getExe initScripts.entrypoint}" ];
+      };
+
+      maxLayers = 2;
+    };
+
+    # This is the analog image to `local/nix` but ubuntu based.
+    ubuntu =
+      let
+        # Update with:
+        # ```shell
+        # nix run "github:nixos/nixpkgs/nixos-unstable#nix-prefetch-docker" -- \
+        #   --image-name ubuntu --image-tag latest
+        # nix run ".#nixosConfigurations.gitlab-runner.config.virtualisation.oci-containers.containers.ubuntu-container.imageFile.originalPasswd" > files/ubuntu-image/etc/passwd
+        # nix run ".#nixosConfigurations.gitlab-runner.config.virtualisation.oci-containers.containers.ubuntu-container.imageFile.originalGroup" > files/ubuntu-image/etc/group
+        # ```
+        imgConf = {
+          imageName = "ubuntu";
+          imageDigest = "sha256:1e622c5f073b4f6bfad6632f2616c7f59ef256e96fe78bf6a595d1dc4376ac02";
+          hash = "sha256-aC8SgxdcMSaaU89YMr/uwE022Yqey2frmeZqr+L1xEU=";
+          finalImageName = "ubuntu";
+          finalImageTag = "latest";
+        };
+        ubuntuBase = pkgs.dockerTools.pullImage imgConf;
+      in
+      (wrapWithStore pkgs.dockerTools.buildLayeredImage {
+        fromImage = ubuntuBase;
+        name = imageNames.ubuntu;
+        tag = "latest";
+
+        inherit extraCommands;
+        inherit fakeRootCommands;
+
+        contents = jobImagePkgs ++ [ files.ubuntuImage ];
+        # No store paths are copied into. We provide them by mounting the
+        # /nix/store.
+        includeStorePaths = false;
+
+        config = {
+          Labels = noPruneLabels;
+          Env = toEnvList envs.ubuntu;
+          Entrypoint = [ "${lib.getExe initScripts.entrypoint}" ];
+        };
+
+        # Only if `build buildLayeredImage`.
+        maxLayers = 3;
+      }).overrideAttrs
+        (
+          f: p: {
+            passthru = p.passthru // {
+              originalPasswd = getFileInBase imgConf "/etc/passwd";
+              originalGroup = getFileInBase imgConf "/etc/group";
+            };
+          }
+        );
+  };
+}
diff --git a/nixos/tests/gitlab/runner/podman-runner/nix-image.nix b/nixos/tests/gitlab/runner/podman-runner/nix-image.nix
index bfb11e9573d9..3fd66a0cfa40 100644
--- a/nixos/tests/gitlab/runner/podman-runner/nix-image.nix
+++ b/nixos/tests/gitlab/runner/podman-runner/nix-image.nix
@@ -363,7 +363,6 @@ dockerTools.buildLayeredImageWithNixDb {
 
   extraCommands = ''
     rm -rf nix-support
-    ln -s /nix/var/nix/profiles nix/var/nix/gcroots/profiles
   '';
   fakeRootCommands = ''
     chmod 1777 tmp
diff --git a/nixos/tests/gitlab/runner/podman-runner/scripts/copy-to-nix-store.nix b/nixos/tests/gitlab/runner/podman-runner/scripts/copy-to-nix-store.nix
new file mode 100644
index 000000000000..74c2fb4f1b31
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/scripts/copy-to-nix-store.nix
@@ -0,0 +1,54 @@
+# Script to copy all derivations from a podman `image`
+# to the nix store in volume `podman-volume`.
+{
+  writeShellApplication,
+  podman,
+  coreutils,
+  imageDrv,
+  image ? "local/nix-daemon",
+  podman-volume ? "nix-daemon-store",
+}:
+writeShellApplication {
+  name = "gitlab-runner-copy-to-nix-store";
+
+  runtimeInputs = [
+    podman
+    coreutils
+  ];
+
+  text = # bash
+    ''
+      set -e
+      set -u
+
+      if ! podman volume inspect "${podman-volume}"; then
+        echo "No '${podman-volume}' volume found -> Skip copy derivation to it"
+        exit 0
+      fi
+
+      if ! podman image inspect "${image}"; then
+        echo "Image not know, load it."
+        podman load -i "${imageDrv}"
+      fi
+
+      CMD=$(
+          cat <<"EOF"
+      # Get all store paths.
+      readarray -t DRVS < <(nix-store --gc --print-roots | cut -d ' ' -f 3)
+
+      nix --extra-experimental-features nix-command copy --no-check-sigs --to /nix-custom "''${DRVS[@]}"
+      EOF
+      )
+
+      echo "Podman images:"
+      podman images
+
+      echo "Copy pkgs to '${podman-volume}' from '${image}'."
+      podman run --rm \
+          -v "${podman-volume}:/nix-custom/nix/store" \
+          "${image}" \
+          bash -c "$CMD"
+
+      echo "Successfully copied packages to '${podman-volume}'."
+    '';
+}
diff --git a/nixos/tests/gitlab/runner/podman-runner/scripts/init.nix b/nixos/tests/gitlab/runner/podman-runner/scripts/init.nix
new file mode 100644
index 000000000000..c2a917368f07
--- /dev/null
+++ b/nixos/tests/gitlab/runner/podman-runner/scripts/init.nix
@@ -0,0 +1,125 @@
+# Profile scripts which is sourced.
+{
+  lib,
+  writeShellScriptBin,
+  nix,
+  gosu,
+}:
+let
+  # This script is sourced in the prebuild script
+  # `prebuild.nix`.
+  profileFn =
+    # bash
+    ''
+      function profile() {
+        [ -z "''${__USER_PROFILE_SOURCED:-}" ] || {
+          echo "Profile script already sourced."
+          return 0
+        }
+
+        echo "User: '$(id)'"
+        export USER="$(id -n -u)"
+
+        if [ -z "''${HOME:-}" ]; then
+          if [ "$USER" == "root" ]; then
+            export HOME="/root"
+          else
+            export HOME="/home/$USER"
+          fi
+        fi
+        echo "Home: '$HOME'."
+
+        echo "Sourcing '${nix}/etc/profile.d/nix-daemon.sh'"
+        . "${nix}/etc/profile.d/nix-daemon.sh"
+
+        echo "Define XDG dirs."
+        export XDG_CACHE_HOME="$HOME/.cache"
+        export XDG_CONFIG_HOME="$HOME/.config"
+        export XDG_DATA_HOME="$HOME/.local/share"
+        export XDG_STATE_HOME="$HOME/.local/state"
+
+        export __USER_PROFILE_SOURCED=true
+      }
+    '';
+
+  profile =
+    writeShellScriptBin "profile-script"
+      # bash
+      ''
+        ${profileFn}
+        # Wrap all stdout to err, due to safety
+        # of capturing stdout.
+        profile 1>&2
+        unset profile
+      '';
+
+  profileExec =
+    writeShellScriptBin "profile-exec"
+      # bash
+      ''
+        set -eu -o pipefail
+
+        ${profileFn}
+        profile
+
+        exec "$@"
+      '';
+
+  # This script for the entrypoint in the containers.
+  # Special env. variables which are
+  #
+  # - `CONTAINER_USERSPEC` is a user specification in form 'UID:GID' (e.g. `ci:ci`).
+  #    which will switch the command to execute the command as the given user/group.
+  entrypoint =
+    writeShellScriptBin "entrypoint-script"
+      # bash
+      ''
+        USERSPEC="''${CONTAINER_USERSPEC:-}" # A user spec in form 'UID:GID'.
+        unset CONTAINER_USERSPEC
+
+        ${profileFn}
+
+        function chown_for_user() {
+          if [ "$(id -u)" != 0 ]; then
+            if [ "''${CI:-}" = "true" ]; then
+              echo "ERROR: You must not run this image in CI"
+              echo "       with a user other than 'root', cause it circumvents the entrypoint!"
+              exit 1
+            else
+              echo "WARNING: You run this image not with root which circumvents the"
+              echo "         entrypoint handling for the env. var 'USERSPEC'."
+            fi
+          fi
+
+          if [ -n "$USERSPEC" ]; then
+            if [ "$(id -u)" != 0 ]; then
+              echo "ERROR: Cannot switch to user '$USERSPEC'. Need to be root!"
+              exit 1
+            fi
+
+            if [ -d "$CI_PROJECT_DIR" ]; then
+              echo "Chowning 'CI_PROJECT_DIR=$CI_PROJECT_DIR' to '$USERSPEC'."
+              chown -R "$USERSPEC" "$CI_PROJECT_DIR"
+            else
+              echo "WARNING: No directory 'CI_PROJECT_DIR=$CI_PROJECT_DIR' to chown."
+            fi
+          fi
+        }
+
+        function dispatch() {
+          if [ -n "$USERSPEC" ]; then
+            echo "Switching to user '$USERSPEC'."
+            "${lib.getExe gosu}" "$USERSPEC" "${lib.getExe profileExec}" "$@"
+          else
+            "${lib.getExe profileExec}" "$@"
+          fi
+        }
+
+        chown_for_user >&2
+        dispatch "$@" >&2
+      '';
+
+in
+{
+  inherit entrypoint profile;
+}
diff --git a/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix b/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix
index 4e78638f09a5..958d669c1b90 100644
--- a/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix
+++ b/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix
@@ -1,7 +1,12 @@
-{ writeShellScriptBin, nix }:
+{
+  lib,
+  writeShellScriptBin,
+  profileScript,
+}:
 writeShellScriptBin "gitlab-runner-pre-build-script"
   # bash
   ''
+    # shellcheck disable=SC1091
     set -e
     set -u
 
@@ -17,13 +22,9 @@ writeShellScriptBin "gitlab-runner-pre-build-script"
     }
 
     function setup() {
-        # We need to allow modification of nix config for cachix as
-        # otherwise it is link to the read only file in the store.
-        cp --remove-destination \
-            "$(readlink -f /etc/nix/nix.conf)" /etc/nix/nix.conf
+        echo "Source profile script."
+        . "${lib.getExe profileScript}"
 
-        # shellcheck disable=SC1091
-        . "${nix}/etc/profile.d/nix-daemon.sh"
     }
 
     function setup_pipeline_scratch_dir() {
@@ -39,14 +40,17 @@ writeShellScriptBin "gitlab-runner-pre-build-script"
     }
 
     function print_info() {
-      echo "Nix version:"
-      nix --version
+      echo "Nix version: $(nix --version)"
+
+      echo "Current working dir: '$(pwd)'."
+      echo "Permissions:"
+      ls -aln .
     }
 
     function main() {
-        print_info
         setup
         setup_pipeline_scratch_dir
+        print_info
     }
 
     section_start gitlab-runner-prebuild "Gitlab-Runner PreBuild Script"
