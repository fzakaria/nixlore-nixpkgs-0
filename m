From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drone{,-oss}: migrate to `pkgs/by-name`
Date: Sun, 05 Apr 2026 19:39:00 +0000
Message-ID: <507040.patch.927d6ef9a641@nixpkgs.nixlore.dev>
In-Reply-To: <507040@nixpkgs.nixlore.dev>
References: <507040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507040/commits/927d6ef9a6414ca6532c5dcafb7e1f9f73c92a12
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drone-oss/package.nix         |  5 +++
 pkgs/by-name/dr/drone/package.nix             | 38 +++++++++++++++++++
 .../continuous-integration/drone/default.nix  | 38 -------------------
 pkgs/top-level/all-packages.nix               |  5 ---
 4 files changed, 43 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/dr/drone-oss/package.nix
 create mode 100644 pkgs/by-name/dr/drone/package.nix
 delete mode 100644 pkgs/development/tools/continuous-integration/drone/default.nix

diff --git a/pkgs/by-name/dr/drone-oss/package.nix b/pkgs/by-name/dr/drone-oss/package.nix
new file mode 100644
index 000000000000..18bce8666292
--- /dev/null
+++ b/pkgs/by-name/dr/drone-oss/package.nix
@@ -0,0 +1,5 @@
+{
+  drone,
+}:
+
+drone.override { enableUnfree = false; }
diff --git a/pkgs/by-name/dr/drone/package.nix b/pkgs/by-name/dr/drone/package.nix
new file mode 100644
index 000000000000..289b868acd76
--- /dev/null
+++ b/pkgs/by-name/dr/drone/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  enableUnfree ? true,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "drone.io${lib.optionalString (!enableUnfree) "-oss"}";
+  version = "2.28.1";
+
+  src = fetchFromGitHub {
+    owner = "harness";
+    repo = "drone";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-p4fsQu46HX8Gc2W/RCvvjI1KZGcN2S/3ZOLty0MHmfg=";
+  };
+
+  vendorHash = "sha256-6a4Xdp8lcPq+GPewQmEPzr9hXjSrqHR7kqw7pqHzjXE=";
+
+  tags = lib.optionals (!enableUnfree) [
+    "oss"
+    "nolimit"
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Continuous Integration platform built on container technology";
+    mainProgram = "drone-server";
+    homepage = "https://github.com/harness/drone";
+    maintainers = with lib.maintainers; [
+      vdemeester
+      techknowlogick
+    ];
+    license = with lib.licenses; if enableUnfree then unfreeRedistributable else asl20;
+  };
+})
diff --git a/pkgs/development/tools/continuous-integration/drone/default.nix b/pkgs/development/tools/continuous-integration/drone/default.nix
deleted file mode 100644
index 777859cedb1f..000000000000
--- a/pkgs/development/tools/continuous-integration/drone/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-  enableUnfree ? true,
-}:
-
-buildGoModule rec {
-  pname = "drone.io${lib.optionalString (!enableUnfree) "-oss"}";
-  version = "2.28.1";
-
-  src = fetchFromGitHub {
-    owner = "harness";
-    repo = "drone";
-    rev = "v${version}";
-    sha256 = "sha256-p4fsQu46HX8Gc2W/RCvvjI1KZGcN2S/3ZOLty0MHmfg=";
-  };
-
-  vendorHash = "sha256-6a4Xdp8lcPq+GPewQmEPzr9hXjSrqHR7kqw7pqHzjXE=";
-
-  tags = lib.optionals (!enableUnfree) [
-    "oss"
-    "nolimit"
-  ];
-
-  doCheck = false;
-
-  meta = {
-    description = "Continuous Integration platform built on container technology";
-    mainProgram = "drone-server";
-    homepage = "https://github.com/harness/drone";
-    maintainers = with lib.maintainers; [
-      vdemeester
-      techknowlogick
-    ];
-    license = with lib.licenses; if enableUnfree then unfreeRedistributable else asl20;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6fee0170889a..0c6306892b86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2246,11 +2246,6 @@ with pkgs;
 
   diffutils = callPackage ../tools/text/diffutils { };
 
-  drone = callPackage ../development/tools/continuous-integration/drone { };
-  drone-oss = callPackage ../development/tools/continuous-integration/drone {
-    enableUnfree = false;
-  };
-
   dsview = libsForQt5.callPackage ../applications/science/electronics/dsview { };
 
   inherit (import ../build-support/dlang/dub-support.nix { inherit callPackage; })
