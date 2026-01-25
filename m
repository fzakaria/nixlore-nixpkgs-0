From: "Jess" <jess@jessie.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] particle-cli: patch usb udev rules to not apply the `plugdev` group
Date: Sun, 25 Jan 2026 07:30:23 +0000
Message-ID: <483570.patch.76f12ff23d90@nixpkgs.nixlore.dev>
In-Reply-To: <483570@nixpkgs.nixlore.dev>
References: <483570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483570/commits/76f12ff23d9060b06ddb52390bccfdebb874d554
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-t-apply-plugdev-group-in-udev-rules.patch | 37 +++++++++++++++++++
 pkgs/by-name/pa/particle-cli/package.nix      |  4 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pa/particle-cli/0001-Don-t-apply-plugdev-group-in-udev-rules.patch

diff --git a/pkgs/by-name/pa/particle-cli/0001-Don-t-apply-plugdev-group-in-udev-rules.patch b/pkgs/by-name/pa/particle-cli/0001-Don-t-apply-plugdev-group-in-udev-rules.patch
new file mode 100644
index 000000000000..08721a3f6834
--- /dev/null
+++ b/pkgs/by-name/pa/particle-cli/0001-Don-t-apply-plugdev-group-in-udev-rules.patch
@@ -0,0 +1,37 @@
+From 3e25951b7681873f96542a5cec0cbf4f2701680c Mon Sep 17 00:00:00 2001
+From: Jess <jess@jessie.cafe>
+Date: Sun, 25 Jan 2026 18:35:57 +1300
+Subject: [PATCH] Don't apply plugdev group in udev rules
+
+---
+ assets/50-particle.rules | 10 +++++-----
+ 1 file changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/assets/50-particle.rules b/assets/50-particle.rules
+index 61092467..66b3d406 100644
+--- a/assets/50-particle.rules
++++ b/assets/50-particle.rules
+@@ -13,15 +13,15 @@
+ # Particle device.
+ #
+ # Core
+-SUBSYSTEMS=="usb", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="607[df]", GROUP="plugdev", MODE="0666", ENV{ID_MM_DEVICE_IGNORE}="1"
++SUBSYSTEMS=="usb", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="607[df]", MODE="0660", TAG+="uaccess", ENV{ID_MM_DEVICE_IGNORE}="1"
+ # Gen 2 (Photon/P1/Electron), Gen 3 (Argon/Boron/Xenon, SoM)
+-SUBSYSTEMS=="usb", ATTRS{idVendor}=="2b04", ATTRS{idProduct}=="[cd]0??", GROUP="plugdev", MODE="0666", ENV{ID_MM_DEVICE_IGNORE}="1"
++SUBSYSTEMS=="usb", ATTRS{idVendor}=="2b04", ATTRS{idProduct}=="[cd]0??", MODE="0660", TAG+="uaccess", ENV{ID_MM_DEVICE_IGNORE}="1"
+ # Particle Programmer Shield v1.0
+-SUBSYSTEMS=="usb", ATTRS{idVendor}=="0403", ATTRS{idProduct}=="6010", GROUP="plugdev", MODE="0666", ENV{ID_MM_DEVICE_IGNORE}="1"
++SUBSYSTEMS=="usb", ATTRS{idVendor}=="0403", ATTRS{idProduct}=="6010", MODE="0660", TAG+="uaccess", ENV{ID_MM_DEVICE_IGNORE}="1"
+ # Particle Debugger
+-SUBSYSTEMS=="usb", ATTRS{idVendor}=="0d28", ATTRS{idProduct}=="0204", GROUP="plugdev", MODE="0666", ENV{ID_MM_DEVICE_IGNORE}="1"
++SUBSYSTEMS=="usb", ATTRS{idVendor}=="0d28", ATTRS{idProduct}=="0204", MODE="0660", TAG+="uaccess", ENV{ID_MM_DEVICE_IGNORE}="1"
+ # Tachyon in EDL mode
+-SUBSYSTEM=="usb", ATTRS{idProduct}=="9008", ATTRS{idVendor}=="05c6", GROUP="plugdev", MODE="0666"
++SUBSYSTEM=="usb", ATTRS{idProduct}=="9008", ATTRS{idVendor}=="05c6", MODE="0660", TAG+="uaccess"
+ #
+ # If you share your linux system with other users, or just don't like the
+ # idea of write permission for everybody, you can replace MODE:="0666" with
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/pa/particle-cli/package.nix b/pkgs/by-name/pa/particle-cli/package.nix
index a1743386a1ca..109f454d9061 100644
--- a/pkgs/by-name/pa/particle-cli/package.nix
+++ b/pkgs/by-name/pa/particle-cli/package.nix
@@ -19,6 +19,10 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-rHT8ZLBe3uO1NxrbVBdrh0fn9gvBVq4XE8Gfhcshq/E=";
 
+  patches = [
+    ./0001-Don-t-apply-plugdev-group-in-udev-rules.patch
+  ];
+
   buildInputs = [
     udev
   ];
