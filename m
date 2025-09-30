From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] nixos: add cygwin system builder
Date: Tue, 30 Sep 2025 16:23:35 +0000
Message-ID: <447520.patch.0bdefdd1ee44@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/0bdefdd1ee44d476fa1bb1e542bb02561103ed81
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/cygwin/profile.nix |  94 ++++++++++++
 nixos/maintainers/scripts/cygwin/system.nix  |  76 ++++++++++
 nixos/maintainers/scripts/cygwin/tarball.nix | 146 +++++++++++++++++++
 nixos/release.nix                            |  26 ++++
 4 files changed, 342 insertions(+)
 create mode 100644 nixos/maintainers/scripts/cygwin/profile.nix
 create mode 100644 nixos/maintainers/scripts/cygwin/system.nix
 create mode 100644 nixos/maintainers/scripts/cygwin/tarball.nix

diff --git a/nixos/maintainers/scripts/cygwin/profile.nix b/nixos/maintainers/scripts/cygwin/profile.nix
new file mode 100644
index 000000000000..2ccc1be8bec6
--- /dev/null
+++ b/nixos/maintainers/scripts/cygwin/profile.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+{
+  imports = [
+    ../../../modules/profiles/minimal.nix
+  ];
+
+  config = lib.mkIf pkgs.stdenv.hostPlatform.isCygwin {
+    boot = {
+      bcache.enable = false;
+      initrd = {
+        supportedFilesystems = [ ];
+      };
+      kernel.sysctl = lib.mkForce { };
+      loader.grub.enable = false;
+      modprobeConfig.enable = false;
+      supportedFilesystems = [ ];
+    };
+
+    console.enable = false;
+
+    fonts.fontconfig.enable = false;
+
+    # the default requires glibcLocales
+    i18n.supportedLocales = [ ];
+
+    networking = {
+      dhcpcd.enable = false;
+      firewall.enable = false;
+      resolvconf.enable = false;
+    };
+
+    programs = {
+      fuse.enable = false;
+      less.enable = lib.mkForce false;
+      nano.enable = false;
+      ssh.systemd-ssh-proxy.enable = false;
+    };
+
+    security = {
+      pam.enable = false;
+      shadow.enable = false;
+      sudo.enable = false;
+    };
+
+    services = {
+      lvm.enable = false;
+      udev.enable = false;
+    };
+
+    system = {
+      disableInstallerTools = true;
+      # this is needed because tasks/filesystems.nix unconditionally adds
+      # dosfstools, and tasks/filesystems/ext adds e2fsprogs
+      fsPackages = lib.mkForce [ ];
+      # these match the cygwin defaults when "file" is prepended
+      nssDatabases = {
+        passwd = [ "db" ];
+        group = [ "db" ];
+      };
+    };
+
+    systemd = {
+      enable = false;
+      coredump.enable = false;
+    };
+
+    users = {
+      users = lib.mkForce { };
+      groups = lib.mkForce { };
+    };
+
+    environment.corePackages =
+      with pkgs;
+      lib.mkForce [
+        bash
+        coreutils
+        openssh
+        curl
+        config.nix.package
+      ];
+    environment.defaultPackages = lib.mkForce [ ];
+
+    nix = {
+      settings.sandbox = false;
+      package = pkgs.nixVersions.git;
+    };
+  };
+}
diff --git a/nixos/maintainers/scripts/cygwin/system.nix b/nixos/maintainers/scripts/cygwin/system.nix
new file mode 100644
index 000000000000..56027a767895
--- /dev/null
+++ b/nixos/maintainers/scripts/cygwin/system.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+let
+  inherit (pkgs)
+    bash
+    buildEnv
+    coreutils
+    runCommand
+    writeShellScript
+    cygwin
+    ;
+
+  nix = config.nix.package;
+
+  sw = buildEnv {
+    name = "cygwin-root";
+
+    paths = config.environment.systemPackages;
+
+    nativeBuildInputs = [
+      ../../../../pkgs/build-support/setup-hooks/make-symlinks-relative.sh
+    ];
+  };
+
+  activate = writeShellScript "activate" ''
+    (
+      export PATH=${
+        lib.makeBinPath [
+          coreutils
+          nix
+        ]
+      }:/bin
+      mkdir -p /nix/var/nix/gcroots
+      ln -sfn /run/current-system /nix/var/nix/gcroots/current-system
+      mkdir -p /run
+      ln -sfn '${lib.getExe bash}' /bin/sh
+      ln -sfn '@out@' /run/current-system
+      ln -sfn /run/current-system/etc /etc
+      if [[ -f /nix-path-registration ]]; then
+        nix-store --load-db < /nix-path-registration
+        rm -f /nix-path-registration
+      fi
+    )
+  '';
+
+  cygwin1 = cygwin.newlib-cygwin.out + "/bin/cygwin1.dll";
+
+in
+{
+  options = {
+    system.cygwin.toplevel = lib.mkOption {
+      type = lib.types.package;
+      readOnly = true;
+    };
+  };
+
+  imports = [
+    ./profile.nix
+  ];
+
+  config = {
+    system.cygwin.toplevel = runCommand "cygwin-system" { } ''
+      mkdir "$out"
+      ln -sr "${sw}" "$out"/sw
+      ln -sr "${cygwin1}" "$out"/
+      cp "${activate}" "$out"/activate
+      substituteInPlace $out/activate --subst-var-by out "$out"
+      ln -sr "${config.system.build.etc}"/etc $out/etc
+    '';
+  };
+}
diff --git a/nixos/maintainers/scripts/cygwin/tarball.nix b/nixos/maintainers/scripts/cygwin/tarball.nix
new file mode 100644
index 000000000000..3f05487b18d7
--- /dev/null
+++ b/nixos/maintainers/scripts/cygwin/tarball.nix
@@ -0,0 +1,146 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+let
+  inherit (pkgs)
+    bash
+    buildPackages
+    cygwin
+    gnutar
+    lib
+    runCommand
+    writeShellScript
+    writeText
+    ;
+
+  nix = config.nix.package;
+
+  bootScript = writeText "cygwin.ps1" (
+    lib.replaceString "\n" "\r\n" ''
+      $ErrorActionPreference = 'Stop'
+      cp $PSScriptRoot\nix\var\nix\profiles\system\cygwin1.dll $PSScriptRoot\bin\cygwin1.dll
+      $bash = "$PSScriptRoot${lib.replaceString "/" "\\" (lib.getBin bash).outPath}\bin\bash.exe"
+      & $bash /nix/var/nix/profiles/system/activate
+      if (!$?) { throw 'activation script failed' }
+      & $bash --login -i $args
+      if (!$?) { exit 1 }
+    ''
+  );
+
+  cygwin1 = cygwin.newlib-cygwin.out + "/bin/cygwin1.dll";
+
+in
+{
+  options.system.cygwin.tarball = lib.mkOption {
+    type = lib.types.package;
+    readOnly = true;
+  };
+
+  config = {
+    environment.etc."profile".text = ''
+      export CYGWIN=winsymlinks=native\ $CYGWIN
+    '';
+
+    system.cygwin = {
+
+      tarball =
+        let
+          install = writeText "install.ps1" (
+            lib.replaceString "\n" "\r\n" ''
+              param ([Parameter(Mandatory=$true)][string]$dir)
+
+              $ErrorActionPreference = 'Stop'
+
+              $_ = mkdir -force $dir
+
+              fsutil file setCaseSensitiveInfo $dir enable
+              if (!$?) { throw 'setCaseSensitiveInfo failed, this may require: Enable-WindowsOptionalFeature -Online -FeatureName Microsoft-Windows-Subsystem-Linux' }
+
+              $_ = ni $dir\.test-target
+              try {
+                cmd /c mklink $dir\.test-link $dir\.test-target
+                if (!$?) {
+                  throw 'failed to create symbolic link: developer mode may need to be enabled'
+                }
+              } catch {
+                throw
+              } finally {
+                rm $dir\.test-target
+              }
+              rm $dir\.test-link
+
+              $env:CYGWIN = "winsymlinks=native"
+              # create cygwin1.dll so that symlinks to it are created properly
+              if(!(Test-Path $dir\bin\cygwin1.dll))
+              {
+                mkdir -f $dir\bin
+                ni $dir\bin\cygwin1.dll
+              }
+              & $PSScriptRoot\tar -C $dir --force-local -xpf $PSScriptRoot\${config.system.cygwin.tarball.fileName}.tar${config.system.cygwin.tarball.extension}
+              if (!$?) { throw 'failed to extract tarball' }
+            ''
+          );
+
+          system = config.system.cygwin.toplevel;
+        in
+        (pkgs.callPackage ../../../lib/make-system-tarball.nix {
+          # HACK: disable compression
+          compressCommand = "cat";
+          compressionExtension = "";
+
+          contents = [
+            {
+              source = bootScript;
+              target = "cygwin.ps1";
+            }
+          ];
+
+          storeContents = [
+            {
+              object = system;
+              symlink = "none";
+            }
+          ];
+
+          extraCommands = buildPackages.writeShellScript "extra-commands.sh" ''
+            chmod -R +w nix
+            mkdir -p tmp nix/var/nix/profiles dev
+            mkdir -m 01777 dev/{shm,mqueue}
+            ln -s "$(realpath -s --relative-to=/nix/var/nix/profiles "${system}")" nix/var/nix/profiles/system
+            find . -type l -print0 | while read -r -d "" f; do
+                symlinkTarget=$(readlink "$f")
+                if [[ "$symlinkTarget"/ != /nix/store* ]]; then
+                    # skip this symlink as it doesn't point to /nix/store
+                    continue
+                fi
+
+                relativeTarget=''${symlinkTarget#/}
+
+                if [ ! -e "$relativeTarget" ]; then
+                    echo "the symlink $f is broken, it points to $relativeTarget (which is missing)"
+                fi
+
+                relativeTarget=$(realpath -s --relative-to=$(dirname "$f") "$relativeTarget")
+
+                echo "changing symlink $f -> $symlinkTarget to $relativeTarget"
+                ln -snf "$relativeTarget" "$f"
+            done
+
+            mkdir -p "$out"/tarball
+            cp "${install}" "$out"/tarball/install.ps1
+            cp "${gnutar}/bin/tar.exe" "$out"/tarball/
+            for dll in "${gnutar}/bin"/*.dll; do
+              if [[ $dll != */cygwin1.dll ]]; then
+                cp "$dll" "$out"/tarball/
+              fi
+            done
+            cp "${cygwin1}" "$out"/tarball/
+          '';
+        });
+    };
+  };
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 0fcc22981be5..da1d79ffba2d 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -456,6 +456,32 @@ rec {
         )
       );
 
+  cygwinTarball =
+    forMatchingSystems
+      [
+        "x86_64-linux"
+        "aarch64-linux"
+      ]
+      (
+        system:
+
+        hydraJob (
+          (import lib/eval-config.nix {
+            system = null;
+            modules = [
+              configuration
+              versionModule
+              ./maintainers/scripts/cygwin/system.nix
+              ./maintainers/scripts/cygwin/tarball.nix
+              {
+                nixpkgs.buildPlatform = lib.mkDefault system;
+                nixpkgs.hostPlatform = lib.mkDefault "x86_64-cygwin";
+              }
+            ];
+          }).config.system.cygwin.tarball
+        )
+      );
+
   # Ensure that all packages used by the minimal NixOS config end up in the channel.
   dummy = forAllSystems (
     system:
