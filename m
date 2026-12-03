From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openrc: init at 0.64.4
Date: Thu, 03 Dec 2026 10:34:13 +0000
Message-ID: <597017.patch.ece979de82ca@nixpkgs.nixlore.dev>
In-Reply-To: <597017@nixpkgs.nixlore.dev>
References: <597017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597017/commits/ece979de82ca13b3920ba15199d1a524715bb4e8
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openrc/fix-runlevel-symlinks.patch     |  18 ++++
 pkgs/by-name/op/openrc/package.nix            | 102 ++++++++++++++++++
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/op/openrc/fix-runlevel-symlinks.patch
 create mode 100644 pkgs/by-name/op/openrc/package.nix

diff --git a/pkgs/by-name/op/openrc/fix-runlevel-symlinks.patch b/pkgs/by-name/op/openrc/fix-runlevel-symlinks.patch
new file mode 100644
index 000000000000..5dc39cab1b0b
--- /dev/null
+++ b/pkgs/by-name/op/openrc/fix-runlevel-symlinks.patch
@@ -0,0 +1,18 @@
+--- a/runlevels/meson.build
++++ b/runlevels/meson.build
+@@ -87,13 +87,13 @@
+   foreach service: runlevels[runlevel]
+     install_symlink(service,
+       install_dir: runlevel_dir / runlevel,
+-      pointing_to: init_d_dir / service) 
++      pointing_to: '../../init.d' / service) 
+   endforeach
+   if get_option('sysvinit') == true and os == 'linux' and runlevel == 'default'
+     foreach tty : get_option('agetty')
+       install_symlink('agetty.' + tty,
+         install_dir: runlevel_dir / runlevel,
+-        pointing_to: init_d_dir / 'agetty.' + tty)
++        pointing_to: '../../init.d' / 'agetty.' + tty)
+     endforeach
+   endif
+ endforeach
diff --git a/pkgs/by-name/op/openrc/package.nix b/pkgs/by-name/op/openrc/package.nix
new file mode 100644
index 000000000000..9906e6d233a3
--- /dev/null
+++ b/pkgs/by-name/op/openrc/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  zsh,
+  pkg-config,
+  libcap,
+  linux-pam,
+  audit,
+  libselinux,
+  libxcrypt,
+  nix-update-script,
+  testers,
+  withPAM ? true,
+  withSELinux ? false,
+  withAudit ? false,
+  rcPath ? [
+    "/etc"
+    "/run/units/.db/openrc"
+  ],
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openrc";
+  version = "0.64.4";
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenRC";
+    repo = "openrc";
+    tag = finalAttrs.version;
+    hash = "sha256-wgNC93DwjdJe0uBw8esD5r/cRfR5bxoXhBfO1ajGdOw=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libcap
+  ]
+  ++ lib.optionals withPAM [ linux-pam ]
+  ++ lib.optionals withSELinux [
+    libselinux
+    libxcrypt
+  ]
+  ++ lib.optionals withAudit [ audit ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [ versionCheckHook ];
+
+  mesonFlags = with lib; [
+    (mesonBool "pam" withPAM)
+    (mesonBool "pkgconfig" true)
+    (mesonBool "sysvinit" false)
+    (mesonBool "zsh-completions" true)
+    (mesonEnable "selinux" withSELinux)
+    (mesonBool "newnet" false)
+    (mesonEnable "audit" withAudit)
+    (mesonOption "local_prefix" "/usr/local")
+    (mesonOption "sysconfdir" "${placeholder "out"}/etc")
+    (mesonOption "shell" "${lib.getExe zsh}")
+    (mesonOption "rc_path" (lib.concatStringsSep "," rcPath))
+  ];
+
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "rc-status --version";
+      };
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Dependency-based init system that works with the system-provided init program";
+    homepage = "https://github.com/OpenRC/openrc";
+    downloadPage = "https://github.com/OpenRC/openrc";
+    changelog = "https://github.com/OpenRC/openrc/blob/${finalAttrs.src.tag}/NEWS.md";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.linux;
+    mainProgram = "rc-status";
+    pkgConfigModules = [
+      "einfo"
+      "openrc"
+    ];
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
