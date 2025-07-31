From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: add a hook to moduleBuildDependencies to add makeFlags
Date: Thu, 31 Jul 2025 19:50:44 +0000
Message-ID: <429937.patch.92f4ec9b2b77@nixpkgs.nixlore.dev>
In-Reply-To: <429937@nixpkgs.nixlore.dev>
References: <429937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429937/commits/92f4ec9b2b775b472f84ddc72cbce88cdab27ca0
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/add-linux-make-flags-hook.sh | 5 +++++
 pkgs/os-specific/linux/kernel/manual-config.nix            | 5 +++++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/add-linux-make-flags-hook.sh

diff --git a/pkgs/os-specific/linux/kernel/add-linux-make-flags-hook.sh b/pkgs/os-specific/linux/kernel/add-linux-make-flags-hook.sh
new file mode 100644
index 000000000000..ff2835e5e6b8
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/add-linux-make-flags-hook.sh
@@ -0,0 +1,5 @@
+addLinuxMakeFlags() {
+    prependToVar makeFlags @commonMakeFlags@
+}
+
+preConfigureHooks+=(addLinuxMakeFlags)
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index e054ab30ab4e..9528cbfceb9c 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPackages,
+  makeSetupHook,
   runCommand,
   bc,
   bison,
@@ -166,6 +167,10 @@ lib.makeOverridable (
           elfutils
           # module makefiles often run uname commands to find out the kernel version
           (buildPackages.deterministic-uname.override { inherit modDirVersion; })
+          (makeSetupHook {
+            name = "add-linux-make-flags-hook";
+            substitutions = { inherit commonMakeFlags; };
+          } ./add-linux-make-flags-hook.sh)
         ]
         ++ optional (lib.versionAtLeast version "5.13") zstd
         ++ optionals withRust [
