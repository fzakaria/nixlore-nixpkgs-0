From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/59] rocmPackages_10: init
Date: Tue, 27 Oct 2026 04:25:53 +0000
Message-ID: <579523.patch.fd15a8a16162@nixpkgs.nixlore.dev>
In-Reply-To: <579523@nixpkgs.nixlore.dev>
References: <579523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579523/commits/fd15a8a16162dd5b2f587b046518bf14f41e7529
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an empty rocmPackages_10 scope next to rocmPackages, sharing its
structure (rocm-modules/10/default.nix is derived from
rocm-modules/default.nix). The following PRs add the ROCm 10.1 packages
to it tier by tier; a final PR on staging switches rocmPackages over.
Following the rocmPackages_5/_6 layout.

It is deliberately not wrapped in recurseIntoAttrs, so Hydra and the CI
rebuild count are unaffected until the switch.

The update script runs with maxMajor = 10, the therock- tag prefix, and
setName = "rocmPackages_10".

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/rocm-modules/10/default.nix

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
new file mode 100644
index 000000000000..47b10a6e9e7f
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  newScope,
+}:
+
+let
+  outer = lib.makeScope newScope (self: {
+
+    rocmUpdateScript = self.callPackage ../update.nix {
+      maxMajor = 10;
+      tagPrefixes = [
+        "rocm"
+        "therock"
+      ];
+      setName = "rocmPackages_10";
+    };
+  });
+in
+outer
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84975494cd37..3d980af6b639 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1818,6 +1818,8 @@ with pkgs;
     ;
 
   rocmPackages = recurseIntoAttrs (callPackage ../development/rocm-modules { });
+  # Kept out of Hydra until the default ROCm scope switches.
+  rocmPackages_10 = callPackage ../development/rocm-modules/10 { };
 
   tsm-client-withGui = callPackage ../by-name/ts/tsm-client/package.nix { enableGui = true; };
 
