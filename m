From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] google-compute-engine: move python module to pkgs/development/python-modules
Date: Mon, 26 Jan 2026 03:28:52 +0000
Message-ID: <483858.patch.2b99d0102e77@nixpkgs.nixlore.dev>
In-Reply-To: <483858@nixpkgs.nixlore.dev>
References: <483858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483858/commits/2b99d0102e770745d832c5de560f89491a6ae02f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-compute-engine/default.nix         | 71 +++++++++++++++++++
 .../google-compute-engine/default.nix         | 71 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 72 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/development/python-modules/google-compute-engine/default.nix
 delete mode 100644 pkgs/tools/virtualization/google-compute-engine/default.nix

diff --git a/pkgs/development/python-modules/google-compute-engine/default.nix b/pkgs/development/python-modules/google-compute-engine/default.nix
new file mode 100644
index 000000000000..26a2fea8ad55
--- /dev/null
+++ b/pkgs/development/python-modules/google-compute-engine/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  bash,
+  bashInteractive,
+  util-linux,
+  setuptools,
+  distro,
+  udevCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "google-compute-engine";
+  version = "20190124";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "GoogleCloudPlatform";
+    repo = "compute-image-packages";
+    rev = version;
+    sha256 = "08cy0jd463kng6hwbd3nfldsp4dpd2lknlvdm88cq795wy0kh4wp";
+  };
+
+  buildInputs = [ bash ];
+  propagatedBuildInputs = [
+    setuptools
+    distro
+  ];
+
+  nativeBuildInputs = [
+    udevCheckHook
+  ];
+
+  postPatch = ''
+    for file in $(find google_compute_engine -type f); do
+      substituteInPlace "$file" \
+        --replace /bin/systemctl "/run/current-system/systemd/bin/systemctl" \
+        --replace /bin/bash "${bashInteractive}/bin/bash" \
+        --replace /sbin/hwclock "${util-linux}/bin/hwclock"
+      # SELinux tool ???  /sbin/restorecon
+    done
+
+    substituteInPlace google_config/udev/64-gce-disk-removal.rules \
+      --replace /bin/sh "${bash}/bin/sh" \
+      --replace /bin/umount "${util-linux}/bin/umount" \
+      --replace /usr/bin/logger "${util-linux}/bin/logger"
+  '';
+
+  postInstall = ''
+    # allows to install the package in `services.udev.packages` in NixOS
+    mkdir -p $out/lib/udev/rules.d
+    cp -r google_config/udev/*.rules $out/lib/udev/rules.d
+
+    # sysctl snippets will be used by google-compute-config.nix
+    mkdir -p $out/sysctl.d
+    cp google_config/sysctl/*.conf $out/sysctl.d
+
+    patchShebangs $out/bin/*
+  '';
+
+  pythonImportsCheck = [ "google_compute_engine" ];
+
+  meta = {
+    description = "Google Compute Engine tools and services";
+    homepage = "https://github.com/GoogleCloudPlatform/compute-image-packages";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ zimbatm ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
deleted file mode 100644
index 26a2fea8ad55..000000000000
--- a/pkgs/tools/virtualization/google-compute-engine/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  bash,
-  bashInteractive,
-  util-linux,
-  setuptools,
-  distro,
-  udevCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "google-compute-engine";
-  version = "20190124";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "GoogleCloudPlatform";
-    repo = "compute-image-packages";
-    rev = version;
-    sha256 = "08cy0jd463kng6hwbd3nfldsp4dpd2lknlvdm88cq795wy0kh4wp";
-  };
-
-  buildInputs = [ bash ];
-  propagatedBuildInputs = [
-    setuptools
-    distro
-  ];
-
-  nativeBuildInputs = [
-    udevCheckHook
-  ];
-
-  postPatch = ''
-    for file in $(find google_compute_engine -type f); do
-      substituteInPlace "$file" \
-        --replace /bin/systemctl "/run/current-system/systemd/bin/systemctl" \
-        --replace /bin/bash "${bashInteractive}/bin/bash" \
-        --replace /sbin/hwclock "${util-linux}/bin/hwclock"
-      # SELinux tool ???  /sbin/restorecon
-    done
-
-    substituteInPlace google_config/udev/64-gce-disk-removal.rules \
-      --replace /bin/sh "${bash}/bin/sh" \
-      --replace /bin/umount "${util-linux}/bin/umount" \
-      --replace /usr/bin/logger "${util-linux}/bin/logger"
-  '';
-
-  postInstall = ''
-    # allows to install the package in `services.udev.packages` in NixOS
-    mkdir -p $out/lib/udev/rules.d
-    cp -r google_config/udev/*.rules $out/lib/udev/rules.d
-
-    # sysctl snippets will be used by google-compute-config.nix
-    mkdir -p $out/sysctl.d
-    cp google_config/sysctl/*.conf $out/sysctl.d
-
-    patchShebangs $out/bin/*
-  '';
-
-  pythonImportsCheck = [ "google_compute_engine" ];
-
-  meta = {
-    description = "Google Compute Engine tools and services";
-    homepage = "https://github.com/GoogleCloudPlatform/compute-image-packages";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ zimbatm ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db74541369a1..3c2fc32f313b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6416,7 +6416,7 @@ self: super: with self; {
 
   google-cloud-workstations = callPackage ../development/python-modules/google-cloud-workstations { };
 
-  google-compute-engine = callPackage ../tools/virtualization/google-compute-engine { };
+  google-compute-engine = callPackage ../development/python-modules/google-compute-engine { };
 
   google-crc32c = callPackage ../development/python-modules/google-crc32c { inherit (pkgs) crc32c; };
 
