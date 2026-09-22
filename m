From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] restorecond: init at 3.11
Date: Tue, 22 Sep 2026 11:57:16 +0000
Message-ID: <565823.patch.636c2fbb900a@nixpkgs.nixlore.dev>
In-Reply-To: <565823@nixpkgs.nixlore.dev>
References: <565823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565823/commits/636c2fbb900aca77810f654e4155848b36241640
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restorecond/package.nix    | 69 ++++++++++++++++++++++
 pkgs/os-specific/linux/selinux/default.nix |  1 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/re/restorecond/package.nix

diff --git a/pkgs/by-name/re/restorecond/package.nix b/pkgs/by-name/re/restorecond/package.nix
new file mode 100644
index 000000000000..a0e2f9176242
--- /dev/null
+++ b/pkgs/by-name/re/restorecond/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  glib,
+  libselinux,
+  libsepol,
+  nix-update-script,
+  pkg-config,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "restorecond";
+  # Note: The version here should be kept in sync with `libselinux` and `libsepol`
+  version = "3.11";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "${libsepol.se_url}/${finalAttrs.version}/restorecond-${finalAttrs.version}.tar.gz";
+    hash = "sha256-9AzlJG1CdGsi2+NjxDxuvSjQUbVo5MBtLewcS4qHpco=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libselinux
+    glib
+    libsepol
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "SBINDIR=$(out)/bin"
+    "ETCDIR=$(out)/etc"
+    "INITDIR=$(out)/etc/rc.d/init.d"
+    "SELINUXDIR=$(out)/etc/selinux"
+    "AUTOSTARTDIR=$(out)/etc/xdg/autostart"
+    "LOCALEDIR=$(out)/share/locale"
+    "MAN5DIR=$(out)/share/man/man5"
+    "SYSTEMDSYSTEMUNITDIR=$(out)/lib/systemd/system"
+    "SYSTEMDUSERUNITDIR=$(out)/lib/systemd/user"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^([0-9\\.]+)$"
+    ];
+  };
+
+  postFixup = ''
+    substituteInPlace $out/lib/systemd/*/* \
+      --replace-warn /usr/sbin $out/bin
+  '';
+
+  meta = {
+    inherit (libsepol.meta)
+      maintainers
+      ;
+
+    description = "SELinux automatic relabeling daemon";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "restorecond";
+  };
+})
diff --git a/pkgs/os-specific/linux/selinux/default.nix b/pkgs/os-specific/linux/selinux/default.nix
index 2a539affbd35..c11cd80b7734 100644
--- a/pkgs/os-specific/linux/selinux/default.nix
+++ b/pkgs/os-specific/linux/selinux/default.nix
@@ -4,6 +4,7 @@
   libsemanage,
   libsepol,
   policycoreutils,
+  restorecond,
   selinux-python,
   selinux-refpolicy,
   selinux-sandbox,
