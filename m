From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/56] rocmPackages_10: share rocprof-compute-viewer, mscclpp with rocmPackages
Date: Tue, 27 Oct 2026 04:26:07 +0000
Message-ID: <579521.patch.fc862ae387e4@nixpkgs.nixlore.dev>
In-Reply-To: <579521@nixpkgs.nixlore.dev>
References: <579521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579521/commits/fc862ae387e4cdbdf7f70878ff03066dcd89e4c3
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rocprof-compute-viewer, mscclpp are unchanged between ROCm 7.2.4 and
10.1 (no 10.x upstream release, or versioned independently of ROCm), so
the rocmPackages_10 scope calls the existing expression instead of
copying it.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index fc71188cf36b..6adebf4b7c68 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -82,8 +82,12 @@ let
         inherit (llvm) clang;
       };
 
+      rocprof-compute-viewer = self.callPackage ../rocprof-compute-viewer { };
+
       roctracer = self.callPackage ./roctracer { };
 
+      mscclpp = self.callPackage ../mscclpp { };
+
       half = self.callPackage ./half { };
 
       # Even if config.rocmSupport is false we need rocmSupport true
