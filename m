From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/36] rocmPackages.rocm-bandwidth-test: remove
Date: Wed, 14 Oct 2026 04:44:20 +0000
Message-ID: <573885.patch.2d2884a4f059@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/2d2884a4f0591d8368050c7935ec6ce2c7b41762
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream retired rocm_bandwidth_test during the TheRock 7.x series and it
has received no updates in nixpkgs since 6.3.3. No package depends on it.

https://rocm.docs.amd.com/projects/rocm_bandwidth_test/en/latest/index.html

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/default.nix     |  8 ++--
 .../rocm-bandwidth-test/default.nix           | 45 -------------------
 2 files changed, 4 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix

diff --git a/pkgs/development/rocm-modules/default.nix b/pkgs/development/rocm-modules/default.nix
index a7bf4d9af0c6..d688dba4512a 100644
--- a/pkgs/development/rocm-modules/default.nix
+++ b/pkgs/development/rocm-modules/default.nix
@@ -245,15 +245,15 @@ let
           ) { } attrPaths;
       };
 
-      rocm-bandwidth-test = self.callPackage ./rocm-bandwidth-test {
-        rocmPackages = self;
-      };
-
       rocm-tests = self.callPackage ./rocm-tests {
         rocmPackages = self;
       };
     }
     // lib.optionalAttrs config.allowAliases {
+      rocm-bandwidth-test = throw ''
+        'rocm-bandwidth-test' has been removed as it is no longer maintained upstream.
+      ''; # Added 2026-10-14
+
       rpp-opencl = throw ''
         'rpp-opencl' has been removed as it has been broken for a year and has no consuming packages.
         Use 'rpp' or 'rpp-cpu' instead.
diff --git a/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix b/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
deleted file mode 100644
index 04cc98328aad..000000000000
--- a/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rocmPackages,
-  cmake,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rocm-bandwidth-test";
-  # Kept at 6.3.3: rocm_bandwidth_test has no ROCm 10.x tag (newest upstream is
-  # rocm-7.2.4). Standalone diagnostic utility; updating it is a separate change.
-  version = "6.3.3";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocm_bandwidth_test";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-dHyfYpRB13wUvim152nZ61McZOQ1zUZFx4dUo2vVqZM=";
-  };
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [ rocmPackages.rocm-runtime ];
-
-  cmakeFlags = [
-    (lib.cmakeFeature "ROCT_INC_DIR" "${rocmPackages.rocm-runtime}/include/libhsakmt")
-  ];
-
-  meta = {
-    description = "Bandwidth test for AMD GPUs supported by ROCm";
-    homepage = "https://github.com/ROCm/rocm_bandwidth_test";
-    changelog = "https://github.com/ROCm/rocm_bandwidth_test/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    mainProgram = "rocm-bandwidth-test";
-    maintainers = with lib.maintainers; [ fangpen ];
-    teams = [ lib.teams.rocm ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
