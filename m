From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] linux: generate deterministic module signatures and certificates
Date: Wed, 07 Oct 2026 05:17:20 +0000
Message-ID: <571181.patch.c736bb8bdbad@nixpkgs.nixlore.dev>
In-Reply-To: <571181@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181/commits/c736bb8bdbadbff46b308d7c755a7b7bcda04900
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/build.nix         | 8 ++++++++
 pkgs/os-specific/linux/kernel/common-config.nix | 4 +++-
 pkgs/os-specific/linux/kernel/common-flags.nix  | 7 +++++++
 3 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 5cc6c7a9a2d7..a7b00d8d307e 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -551,6 +551,14 @@ lib.makeOverridable (
 
       # Delete empty directories
       find -empty -type d -delete
+
+      if [[ -v modules ]]; then
+        # Replace the individual kmodigest single‐module certificates (see
+        # `common-flags.nix`) with a concatenated `modules.cer`.
+        cd -- "$modules/lib/modules/${modDirVersion}"
+        sed 's/$/\.cer/' modules.order | xargs -d'\n' cat > modules.cer
+        sed 's/$/\.cer/' modules.order | xargs -d'\n' rm
+      fi
     '';
 
     stripDebugList = [
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 02d28d4d69b4..49a2f5abd1cd 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -857,7 +857,9 @@ let
       HW_RANDOM = yes;
 
       MODULE_SIG = yes;
-      MODULE_SIG_ALL = no;
+      # We use kmodigest to produce a deterministic single‐module
+      # certificate for each module. This prevents the kernel from
+      # generating its own ephemeral module signing key at build time.
       MODULE_SIG_KEY = freeform "";
 
       # Support ECDSA and ML‐DSA module signatures.
diff --git a/pkgs/os-specific/linux/kernel/common-flags.nix b/pkgs/os-specific/linux/kernel/common-flags.nix
index 7e5b72d490d0..a6601ff5463b 100644
--- a/pkgs/os-specific/linux/kernel/common-flags.nix
+++ b/pkgs/os-specific/linux/kernel/common-flags.nix
@@ -24,6 +24,13 @@
   "HOSTLD=${lib.getExe' buildPackages.stdenv.cc.bintools "${buildPackages.stdenv.cc.targetPrefix}ld"}"
   "ARCH=${stdenv.hostPlatform.linuxArch}"
   "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+
+  # Override the kernel module signing rule to use kmodigest instead.
+  # This works for both in‐tree and external modules. Because not every
+  # external module package has structured attributes enabled yet, we
+  # need to use the Kbuild `$(space)` variable to keep this from
+  # splitting into multiple arguments.
+  "cmd_sign=${lib.getExe buildPackages.kmodigest}$(space)$@"
 ]
 # Add the built in headers the kernel needs
 ++ lib.optionals (stdenv.cc.isClang) (
