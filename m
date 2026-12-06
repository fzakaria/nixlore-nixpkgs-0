From: "indium114" <indium114@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pandora-launcher-unwrapped: fix sandboxing support
Date: Sun, 06 Dec 2026 16:02:42 +0000
Message-ID: <598354.patch.e4fae295567b@nixpkgs.nixlore.dev>
In-Reply-To: <598354@nixpkgs.nixlore.dev>
References: <598354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598354/commits/e4fae295567b2637b49fcd7ec772157cf25c49ef
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-sandboxing.patch                      | 35 +++++++++++++++++++
 .../pa/pandora-launcher-unwrapped/package.nix |  6 ++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pa/pandora-launcher-unwrapped/fix-sandboxing.patch

diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/fix-sandboxing.patch b/pkgs/by-name/pa/pandora-launcher-unwrapped/fix-sandboxing.patch
new file mode 100644
index 000000000000..db36ce934590
--- /dev/null
+++ b/pkgs/by-name/pa/pandora-launcher-unwrapped/fix-sandboxing.patch
@@ -0,0 +1,35 @@
+From 2d89dbe8c270f846ad11a3b9c3acba1853c8dce1 Mon Sep 17 00:00:00 2001
+From: indium114 <indium114@tuta.io>
+Date: Sun, 6 Dec 2026 17:59:04 +0200
+Subject: [PATCH] make bwrap work under nixos
+
+---
+ crates/command/src/unix/linux/bwrap.rs | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/crates/command/src/unix/linux/bwrap.rs b/crates/command/src/unix/linux/bwrap.rs
+index 0ed38f0bf..c48338f26 100644
+--- a/crates/command/src/unix/linux/bwrap.rs
++++ b/crates/command/src/unix/linux/bwrap.rs
+@@ -62,6 +62,9 @@ const SYSTEM_FILES_RO: &[&str] = &[
+     "/sys/class/hwmon",
+     "/sys/class/thermal",
+     "/sys/class/drm",
++    "/nix/store",
++    "/run/opengl-driver",
++    "/run/opengl-driver-32",
+     // NVIDIA kernel module state (needed for driver init in user ns)
+     "/sys/module/nvidia",
+     "/sys/module/nvidia_drm",
+@@ -83,7 +86,8 @@ static ALLOWED_ENV_VARS: Lazy<FxHashSet<&'static OsStr>> = Lazy::new(|| {
+         "DISPLAY",
+         "XAUTHORITY",
+         "WAYLAND_DISPLAY",
+-        "PULSE_SERVER"
++        "PULSE_SERVER",
++        "LD_LIBRARY_PATH",
+     ].iter().map(OsStr::new).collect()
+ });
+
+--
+2.56.1
diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
index 24f2346447a7..15324bf3dd4b 100644
--- a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
@@ -44,6 +44,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-kSWlvcGQ77hHgUnBEWZ1nSLVCKJPIXO51jEWQHwnL+E=";
   };
 
+  # apply @Tomate0613's patch from Moulberry/PandoraLauncher#551 to fix sandboxing support
+  # modified by @indium114 to fix conflicts with the current source
+  patches = [
+    ./fix-sandboxing.patch
+  ];
+
   # Currently the client id is hardcoded and must be patched like this.
   postPatch = lib.optionalString (msaClientID != null) ''
     substituteInPlace crates/auth/src/constants.rs \
