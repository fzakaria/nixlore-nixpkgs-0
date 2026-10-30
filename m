From: "Lythe Marvin L. Lacre" <vcs@4rsxyzt.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: sync Kconfig (2026-10-30)
Date: Fri, 30 Oct 2026 21:42:30 +0000
Message-ID: <581152.patch.d6a0786c34a0@nixpkgs.nixlore.dev>
In-Reply-To: <581152@nixpkgs.nixlore.dev>
References: <581152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581152/commits/d6a0786c34a080f0860263a919a8c57da5b756db
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 0f78bf313696..27b2a03dd6c1 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -88,6 +88,10 @@ let
             # x86 features
             X86_FRED = yes;
             X86_POSTED_MSI = yes;
+
+            # Canonical's Android Binder IPC driver, built as module
+            ANDROID_BINDER_IPC = lib.mkOverride 60 module;
+            ANDROID_BINDERFS = lib.mkOverride 60 module;
           }
           // lib.optionalAttrs (lib.versionOlder (lib.versions.majorMinor version) "7.0") {
             PREEMPT_VOLUNTARY = lib.mkOverride 60 no;
