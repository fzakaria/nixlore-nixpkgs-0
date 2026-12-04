From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] nixos/systemd-initrd: use a merged /usr layout
Date: Fri, 04 Dec 2026 11:44:17 +0000
Message-ID: <597473.patch.3f1259cfc05f@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/3f1259cfc05f3c961aea27bc3bc79345aad69647
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd in the initrd runs the same unmerged /usr check, so the initrd
needs the same layout as the main system before we can drop the
unmerged-usr taint patch.
---
 nixos/modules/services/hardware/udev.nix      |  6 ++---
 nixos/modules/system/boot/systemd/initrd.nix  | 17 +++++++++----
 .../modules/system/boot/systemd/shutdown.nix  |  4 +++-
 nixos/tests/systemd-no-tainted.nix            |  4 ++++
 pkgs/build-support/kernel/make-initrd-ng.nix  |  6 ++++-
 .../kernel/make-initrd-ng/src/main.rs         | 24 ++++++++++++++++---
 6 files changed, 49 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index fc7c7d02317f..f9d145507f53 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -475,13 +475,13 @@ in
     boot.initrd.systemd.contents = {
       "/etc/udev/rules.d".source = udevRulesFor {
         name = "initrd-udev-rules";
-        initrdBin = lib.removeSuffix "/bin" config.boot.initrd.systemd.contents."/bin".source;
+        initrdBin = lib.removeSuffix "/bin" config.boot.initrd.systemd.contents."/usr/bin".source;
         udevPackages = config.boot.initrd.services.udev.packages;
-        udevPath = lib.removeSuffix "/bin" config.boot.initrd.systemd.contents."/bin".source;
+        udevPath = lib.removeSuffix "/bin" config.boot.initrd.systemd.contents."/usr/bin".source;
         udev = config.boot.initrd.systemd.package;
         systemd = config.boot.initrd.systemd.package;
         binPackages = config.boot.initrd.services.udev.binPackages ++ [
-          config.boot.initrd.systemd.contents."/bin".source
+          config.boot.initrd.systemd.contents."/usr/bin".source
         ];
       };
     };
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index b8ba4626a292..9cae4af0b433 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -170,6 +170,14 @@ let
     name = "initrd-${kernel-name}";
     inherit (config.boot.initrd) compressor compressorArgs prepend;
 
+    # Merged /usr layout, otherwise systemd taints the initrd with
+    # unmerged-usr and unmerged-bin.
+    symlinks = {
+      "/bin" = "usr/bin";
+      "/sbin" = "usr/bin";
+      "/usr/sbin" = "bin";
+    };
+
     contents = lib.filter (
       { source, enable, ... }: (!lib.elem source cfg.suppressedStorePaths) && enable
     ) cfg.storePaths;
@@ -573,10 +581,7 @@ in
           in
           "root:${if access then passwd else "*"}:::::::";
 
-        "/bin".source = "${initrdBinEnv}/bin";
-        "/sbin".source = "${initrdBinEnv}/sbin";
         "/usr/bin".source = "${initrdBinEnv}/bin";
-        "/usr/sbin".source = "${initrdBinEnv}/sbin";
 
         "/etc/os-release".source = config.boot.initrd.osRelease;
         "/etc/initrd-release".source = config.boot.initrd.osRelease;
@@ -644,7 +649,11 @@ in
         "${pkgs.bashNonInteractive}/bin"
       ]
       ++ jobScripts
-      ++ [ unitEnv ]
+      ++ [
+        unitEnv
+        # initrdBin packages may be referenced by store path
+        initrdBinEnv
+      ]
       ++ map (c: removeAttrs c [ "text" ]) (builtins.attrValues cfg.contents)
       ++ lib.optional (pkgs.stdenv.hostPlatform.libc == "glibc") "${pkgs.glibc}/lib/libnss_files.so.2";
 
diff --git a/nixos/modules/system/boot/systemd/shutdown.nix b/nixos/modules/system/boot/systemd/shutdown.nix
index def2057c865e..5e6325ce0783 100644
--- a/nixos/modules/system/boot/systemd/shutdown.nix
+++ b/nixos/modules/system/boot/systemd/shutdown.nix
@@ -9,7 +9,9 @@ let
 
   cfg = config.systemd.shutdownRamfs;
 
-  ramfsContents = pkgs.writeText "shutdown-ramfs-contents.json" (builtins.toJSON cfg.storePaths);
+  ramfsContents = pkgs.writeText "shutdown-ramfs-contents.json" (
+    builtins.toJSON { contents = cfg.storePaths; }
+  );
 
 in
 {
diff --git a/nixos/tests/systemd-no-tainted.nix b/nixos/tests/systemd-no-tainted.nix
index 639984afa19f..afcb2fbf8221 100644
--- a/nixos/tests/systemd-no-tainted.nix
+++ b/nixos/tests/systemd-no-tainted.nix
@@ -12,6 +12,10 @@
         assert "Tainted" not in output
         assert "unmerged-usr" not in output
 
+    with subtest("initrd should not report tainted"):
+        output = machine.succeed("journalctl --boot --output=cat _PID=1")
+        assert "System is tainted" not in output
+
     with subtest("activation migrates a /bin directory to a symlink"):
         machine.succeed("rm /bin && mkdir /bin && ln -s /usr/bin/sh /bin/sh")
         machine.succeed("/run/current-system/activate")
diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
index 8fe1f553c9ed..9c749d9b08a5 100644
--- a/pkgs/build-support/kernel/make-initrd-ng.nix
+++ b/pkgs/build-support/kernel/make-initrd-ng.nix
@@ -51,6 +51,10 @@ in
   # form, then linked at the root according to `target`.
   contents,
 
+  # Attribute set of { "/path" = "target"; } symlinks to create as is,
+  # e.g. relative symlinks that do not point into the nix store.
+  symlinks ? { },
+
   # List of uncompressed cpio files to prepend to the initramfs. This
   # can be used to add files in specified paths without them becoming
   # symlinks to store paths.
@@ -77,7 +81,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ;
 
   compress = "${_compressorExecutable} ${lib.escapeShellArgs _compressorArgsReal}";
-  contentsJSON = builtins.toJSON contents;
+  contentsJSON = builtins.toJSON { inherit contents symlinks; };
 
   nativeBuildInputs = [
     makeInitrdNGTool
diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
index 4994da4033d8..3ce004e19893 100644
--- a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
+++ b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
@@ -1,4 +1,4 @@
-use std::collections::{BTreeSet, HashSet, VecDeque};
+use std::collections::{BTreeMap, BTreeSet, HashSet, VecDeque};
 use std::env;
 use std::ffi::{OsStr, OsString};
 use std::fs;
@@ -44,6 +44,14 @@ struct StoreInput {
     dlopen: Option<DLOpenConfig>,
 }
 
+#[derive(Deserialize, Debug)]
+struct Input {
+    contents: Vec<StoreInput>,
+    // Symlinks to create as is, e.g. relative ones that don't point into the store.
+    #[serde(default)]
+    symlinks: BTreeMap<String, String>,
+}
+
 #[derive(PartialEq, Eq, Hash, Clone)]
 struct StorePath {
     path: Box<Path>,
@@ -315,7 +323,7 @@ fn main() -> eyre::Result<()> {
     let args: Vec<String> = env::args().collect();
     let contents =
         fs::read(&args[1]).wrap_err_with(|| format!("failed to open file {:?}", &args[1]))?;
-    let input = serde_json::from_slice::<Vec<StoreInput>>(&contents).wrap_err_with(|| {
+    let input = serde_json::from_slice::<Input>(&contents).wrap_err_with(|| {
         let text = String::from_utf8_lossy(&contents);
         format!("failed to parse JSON '{}' in {:?}", text, &args[1])
     })?;
@@ -327,7 +335,7 @@ fn main() -> eyre::Result<()> {
 
     let mut queue = NonRepeatingQueue::<StorePath>::new();
 
-    for sp in input {
+    for sp in input.contents {
         let obj_path = Path::new(&sp.source);
         queue.push_back(StorePath {
             path: Box::from(obj_path),
@@ -351,5 +359,15 @@ fn main() -> eyre::Result<()> {
         handle_path(out_path, obj, &mut queue)?;
     }
 
+    for (link, target) in &input.symlinks {
+        let link_path = Path::new(output).join(link.trim_start_matches('/'));
+        if let Some(parent) = link_path.parent() {
+            fs::create_dir_all(parent)
+                .wrap_err_with(|| format!("failed to create directories to {:?}", parent))?;
+        }
+        unix::fs::symlink(target, &link_path)
+            .wrap_err_with(|| format!("failed to symlink {:?} to {:?}", target, link_path))?;
+    }
+
     Ok(())
 }
