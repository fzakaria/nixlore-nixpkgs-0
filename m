From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eden: 0.1.1 -> 0.2.0-rc1
Date: Wed, 25 Feb 2026 00:01:00 +0000
Message-ID: <493850.patch.22f1fa7ccf5b@nixpkgs.nixlore.dev>
In-Reply-To: <493850@nixpkgs.nixlore.dev>
References: <493850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493850/commits/22f1fa7ccf5b5b96e66db07384b22c0df72c1174
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eden/aarch64-disable-fastmem.patch | 8 ++++----
 pkgs/by-name/ed/eden/package.nix                   | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ed/eden/aarch64-disable-fastmem.patch b/pkgs/by-name/ed/eden/aarch64-disable-fastmem.patch
index de9a50a070c9..65d9e0b5d8df 100644
--- a/pkgs/by-name/ed/eden/aarch64-disable-fastmem.patch
+++ b/pkgs/by-name/ed/eden/aarch64-disable-fastmem.patch
@@ -1,11 +1,11 @@
 diff --git a/src/common/settings.cpp b/src/common/settings.cpp
-index 2c88356888..96198006b7 100644
+index c952567e63..ac19b9cf84 100644
 --- a/src/common/settings.cpp
 +++ b/src/common/settings.cpp
-@@ -176,7 +176,7 @@ bool IsFastmemEnabled() {
-     if (values.cpu_accuracy.GetValue() == CpuAccuracy::Unsafe) {
+@@ -178,7 +178,7 @@ bool IsFastmemEnabled() {
+         return bool(values.cpuopt_fastmem);
+     else if (values.cpu_accuracy.GetValue() == CpuAccuracy::Unsafe)
          return bool(values.cpuopt_unsafe_host_mmu);
-     }
 -#if !defined(__APPLE__) && !defined(__linux__) && !defined(__ANDROID__) && !defined(_WIN32)
 +#if !defined(__APPLE__) && !defined(__linux__) && !defined(__ANDROID__) && !defined(_WIN32) || (defined(__linux__) && defined(__aarch64__))
      return false;
diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index 03a9d3ed524e..0573d8b07756 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -90,14 +90,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eden";
-  version = "0.1.1";
+  version = "0.2.0-rc1";
 
   src = fetchFromGitea {
     domain = "git.eden-emu.dev";
     owner = "eden-emu";
     repo = "eden";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tkro7ZHgn2809Utf/Li5+OiseywyQKH15eqphxlJZQQ=";
+    hash = "sha256-6vUtNI4lqPffcCpctVv0tDfoqTShaUDGNPEOmfmnkbU=";
   };
 
   nativeBuildInputs = [
