From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kdePackages.kapsule: init at 0-unstable-2026-02-10
Date: Fri, 13 Feb 2026 16:00:19 +0000
Message-ID: <490149.patch.9a60eeb4068b@nixpkgs.nixlore.dev>
In-Reply-To: <490149@nixpkgs.nixlore.dev>
References: <490149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490149/commits/9a60eeb4068b650931b7cc05d36ece8e92772584
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/default.nix            |  1 +
 pkgs/kde/plasma/kapsule/default.nix    | 86 ++++++++++++++++++++++++++
 pkgs/kde/plasma/kapsule/path-fix.patch | 26 ++++++++
 3 files changed, 113 insertions(+)
 create mode 100644 pkgs/kde/plasma/kapsule/default.nix
 create mode 100644 pkgs/kde/plasma/kapsule/path-fix.patch

diff --git a/pkgs/kde/plasma/default.nix b/pkgs/kde/plasma/default.nix
index b51adab7631f..153159cbc355 100644
--- a/pkgs/kde/plasma/default.nix
+++ b/pkgs/kde/plasma/default.nix
@@ -10,6 +10,7 @@
   drkonqi = callPackage ./drkonqi { };
   flatpak-kcm = callPackage ./flatpak-kcm { };
   kactivitymanagerd = callPackage ./kactivitymanagerd { };
+  kapsule = callPackage ./kapsule { };
   kde-cli-tools = callPackage ./kde-cli-tools { };
   kde-gtk-config = callPackage ./kde-gtk-config { };
   kdecoration = callPackage ./kdecoration { };
diff --git a/pkgs/kde/plasma/kapsule/default.nix b/pkgs/kde/plasma/kapsule/default.nix
new file mode 100644
index 000000000000..f8cc5c4d39d7
--- /dev/null
+++ b/pkgs/kde/plasma/kapsule/default.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  extra-cmake-modules,
+  kcmutils,
+  kconfig,
+  kcoreaddons,
+  ki18n,
+  kio,
+  qcoro,
+  qtbase,
+  python3,
+}:
+
+let
+  python = python3.withPackages (
+    p: with p; [
+      httpx
+      dbus-fast
+      typer
+      rich
+      pyyaml
+      pydantic
+    ]
+  );
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kapsule";
+  version = "0-unstable-2026-02-10";
+
+  patches = [
+    ./path-fix.patch
+  ];
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "kde-linux";
+    repo = "kapsule";
+    rev = "d311acfdef187433568e32fada90a0f6dcfaac9b";
+    hash = "sha256-cnk6J6DF1tjxfhjvgu99yWv1f0y2q3VBEXjVDvOYFTM=";
+  };
+
+  postPatch = ''
+    substituteInPlace data/systemd/system/kapsule-daemon.service \
+      --replace-fail \
+      "Environment=PYTHONPATH=@KAPSULE_VENDOR_DIR@:@KAPSULE_PYTHON_DIR@" \
+      "Environment=PYTHONPATH=${python}/${python.sitePackages}:$out/share/kapsule/python"
+    substituteInPlace src/daemon/config.py \
+      --replace-fail "/usr/" "$out/"
+  '';
+
+  # Let the NixOS module handle this.
+  postInstall = ''
+    rm $out/lib/systemd/system/incus.service.d/kapsule-log-dir.conf
+  '';
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "VENDOR_PYTHON_DEPS" false)
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    kcmutils
+    kconfig
+    kcoreaddons
+    ki18n
+    kio
+    qcoro
+    qtbase
+    python3
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+})
diff --git a/pkgs/kde/plasma/kapsule/path-fix.patch b/pkgs/kde/plasma/kapsule/path-fix.patch
new file mode 100644
index 000000000000..ed9e02f362b7
--- /dev/null
+++ b/pkgs/kde/plasma/kapsule/path-fix.patch
@@ -0,0 +1,26 @@
+diff --git a/src/daemon/container_service.py b/src/daemon/container_service.py
+index 72e1b969a1..88a43810d8 100644
+--- a/src/daemon/container_service.py
++++ b/src/daemon/container_service.py
+@@ -49,6 +49,7 @@
+     "LS_COLORS",      # Often huge and causes issues
+     "LESS_TERMCAP_mb", "LESS_TERMCAP_md", "LESS_TERMCAP_me",  # Less colors
+     "LESS_TERMCAP_se", "LESS_TERMCAP_so", "LESS_TERMCAP_ue", "LESS_TERMCAP_us",
++    "PATH",           # Only used to look up su, set by shell afterwards.
+ })
+ 
+ 
+@@ -672,6 +673,13 @@
+             env_args.extend(["--env", f"{key}={value}"])
+             whitelist_keys.append(key)
+ 
++            
++        # Set fixed PATH for su lookup.
++        # Our host system PATH might not have the right PATH to find su inside the container.
++        # e.g. NixOS on the host, Arch as the guest.
++        # NixOS does not have /usr/bin in PATH, so finding su in the guest would fail.
++        env_args.extend(["--env", "PATH=/usr/bin:/bin"])
++
+         # Build the command to run inside the container.
+         #
+         # Always use su -l for consistent behavior whether entering a
