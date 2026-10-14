From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/36] rocmPackages: document packages kept at pre-10.x versions
Date: Wed, 14 Oct 2026 04:44:10 +0000
Message-ID: <573885.patch.179db620f469@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/179db620f469b754ca5860691ff7dd31de9a0bec
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mivisionx, rocm-bandwidth-test, mscclpp and hiprt have no ROCm 10.x tag
(the first two are newest at rocm-7.2.4; mscclpp and hiprt are versioned
independently of ROCm). Add a short comment to each explaining why they are
not bumped with the rest of the set.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 pkgs/development/rocm-modules/hiprt/default.nix               | 1 +
 pkgs/development/rocm-modules/mivisionx/default.nix           | 1 +
 pkgs/development/rocm-modules/mscclpp/default.nix             | 1 +
 pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix | 2 ++
 4 files changed, 5 insertions(+)

diff --git a/pkgs/development/rocm-modules/hiprt/default.nix b/pkgs/development/rocm-modules/hiprt/default.nix
index bd2a9f6f11fd..aecfe2e7fe37 100644
--- a/pkgs/development/rocm-modules/hiprt/default.nix
+++ b/pkgs/development/rocm-modules/hiprt/default.nix
@@ -9,6 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hiprt";
+  # GPUOpen HIPRT is versioned independently of ROCm (no rocm-10.x tag).
   version = "3.0.3.a1525e7";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/rocm-modules/mivisionx/default.nix b/pkgs/development/rocm-modules/mivisionx/default.nix
index a7eb4e647e44..826356316b03 100644
--- a/pkgs/development/rocm-modules/mivisionx/default.nix
+++ b/pkgs/development/rocm-modules/mivisionx/default.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
         "cpu"
     );
 
+  # MIVisionX has no ROCm 10.x tag upstream; rocm-7.2.4 is the newest.
   version = "7.2.4";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/rocm-modules/mscclpp/default.nix b/pkgs/development/rocm-modules/mscclpp/default.nix
index 58a0066a48ab..1fdf9e0e7e30 100644
--- a/pkgs/development/rocm-modules/mscclpp/default.nix
+++ b/pkgs/development/rocm-modules/mscclpp/default.nix
@@ -8,6 +8,7 @@
 }:
 stdenv.mkDerivation {
   pname = "mscclpp";
+  # microsoft/mscclpp is versioned independently of ROCm; pinned by commit.
   version = "unstable-2024-12-13";
   src = fetchFromGitHub {
     owner = "microsoft";
diff --git a/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix b/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
index f3f1b6709538..04cc98328aad 100644
--- a/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
+++ b/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
@@ -8,6 +8,8 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-bandwidth-test";
+  # Kept at 6.3.3: rocm_bandwidth_test has no ROCm 10.x tag (newest upstream is
+  # rocm-7.2.4). Standalone diagnostic utility; updating it is a separate change.
   version = "6.3.3";
 
   src = fetchFromGitHub {
