From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_7_0: Patch 'ptrace dumpable' vulnerability
Date: Fri, 15 May 2026 12:27:54 +0000
Message-ID: <520424.patch.74a480281858@nixpkgs.nixlore.dev>
In-Reply-To: <520424@nixpkgs.nixlore.dev>
References: <520424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520424/commits/74a480281858b804271f121565477593a10974c1
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert this when next 7.0.x will be released

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/os-specific/linux/kernel/patches.nix | 9 +++++++++
 pkgs/top-level/linux-kernels.nix          | 1 +
 2 files changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index db617c867064..a977802ec79f 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -27,4 +27,13 @@
     name = "request-key-helper";
     patch = ./request-key-helper.patch;
   };
+
+  security_ptrace_dumpable = rec {
+    name = "security-ptrace-dumpable";
+    patch = fetchpatch {
+      name = name + ".patch";
+      url = "https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/patch/?id=31e62c2ebbfdc3fe3dbdf5e02c92a9dc67087a3a";
+      sha256 = "sha256-fRjdobOdUN1UC+788vXhW6MXtSMg11H1E4w6TaTkJsE=";
+    };
+  };
 }
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index fb5e3498c376..33fd048aa37a 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -97,6 +97,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.security_ptrace_dumpable
           ];
         };
 
