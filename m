From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/65] rocmPackages_10: share mivisionx with rocmPackages
Date: Tue, 27 Oct 2026 04:27:02 +0000
Message-ID: <579525.patch.1cffc68adffe@nixpkgs.nixlore.dev>
In-Reply-To: <579525@nixpkgs.nixlore.dev>
References: <579525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579525/commits/1cffc68adffe31d53dad608234902c5901279979
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mivisionx is unchanged between ROCm 7.2.4 and 10.1 (no 10.x upstream
release, or versioned independently of ROCm), so the rocmPackages_10
scope calls the existing expression instead of copying it.

Also add rpp-hip, rpp-cpu, mivisionx-hip, mivisionx-cpu.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix | 22 ++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 5d1ef605aea2..f05e592ff9e4 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -4,6 +4,7 @@
   callPackage,
   newScope,
   boost179,
+  opencv,
   python3Packages,
   openmpi,
   stdenv,
@@ -185,6 +186,27 @@ let
 
       rpp = self.callPackage ./rpp { };
 
+      rpp-hip = self.rpp.override { useCPU = false; };
+
+      rpp-cpu = self.rpp.override { useCPU = true; };
+
+      mivisionx = self.callPackage ../mivisionx {
+        stdenv = origStdenv;
+        opencv = opencv.override { enablePython = true; };
+      };
+
+      mivisionx-hip = self.mivisionx.override {
+        rpp = self.rpp-hip;
+        useOpenCL = false;
+        useCPU = false;
+      };
+
+      mivisionx-cpu = self.mivisionx.override {
+        rpp = self.rpp-cpu;
+        useOpenCL = false;
+        useCPU = true;
+      };
+
       # Even if config.rocmSupport is false we need rocmSupport true
       # version of ucc/ucx in openmpi in this package set
       openmpi = openmpi-orig.override (
