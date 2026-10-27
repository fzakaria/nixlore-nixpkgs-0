From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/58] rocmPackages_10.rocalution: init at 10.1
Date: Tue, 27 Oct 2026 04:26:41 +0000
Message-ID: <579522.patch.a938d12705d8@nixpkgs.nixlore.dev>
In-Reply-To: <579522@nixpkgs.nixlore.dev>
References: <579522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579522/commits/a938d12705d8286c47b1ea0fb41a906e93574d5a
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocalution copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

From the mass bump:
- rocalution, rpp: moved into the rocm-libraries monorepo (sparse

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix       |  2 ++
 .../rocm-modules/10/rocalution/default.nix         | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 440c12459bac..64a17f94a5bc 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -142,6 +142,8 @@ let
 
       rocsolver = self.callPackage ./rocsolver { };
 
+      rocalution = self.callPackage ./rocalution { };
+
       hipsolver = self.callPackage ./hipsolver { };
 
       hipblas-common = self.callPackage ./hipblas-common { };
diff --git a/pkgs/development/rocm-modules/10/rocalution/default.nix b/pkgs/development/rocm-modules/10/rocalution/default.nix
index 8fd50e6fc589..a08359d89b14 100644
--- a/pkgs/development/rocm-modules/10/rocalution/default.nix
+++ b/pkgs/development/rocm-modules/10/rocalution/default.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocalution";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -39,10 +39,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rocALUTION";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-yPM26e8tGNpPScIriAPRb+6OZfdpX4PgE0E9bmc3FkU=";
+    # rocALUTION moved into the rocm-libraries monorepo during the TheRock 7.x series
+    repo = "rocm-libraries";
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocalution"
+      "shared"
+    ];
+    hash = "sha256-peElY9WF9GbITUkeUwW0Ys8UYrUeXQ3Go7uWYGvMZBY=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocalution";
 
   nativeBuildInputs = [
     cmake
