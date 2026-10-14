From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: Apply upstreamed patch to link `ntdll` on Windows
Date: Wed, 14 Oct 2026 11:47:29 +0000
Message-ID: <573979.patch.7f29f74a6294@nixpkgs.nixlore.dev>
In-Reply-To: <573979@nixpkgs.nixlore.dev>
References: <573979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573979/commits/7f29f74a6294e5838698ead94a1f24bd9df940e3
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libutil` calls `NtCreateFile` and `RtlNtStatusToDosError`, which live
in `ntdll`, without linking it. It only links because the monolithic
MinGW gcc, configured for the `mcf` threading model, appends `-lntdll`
to every link through its specs. With a toolchain that does not, such as
`gccNGPackages`, it fails:

    undefined reference to `NtCreateFile'
    undefined reference to `RtlNtStatusToDosError'

Apply NixOS/nix#16306, which is on Nix's master and maintenance branches
but not in any releases yet, to 2.31, 2.34 and 2.35. Only on Windows, so
`nix` is not rebuilt anywhere else; `nixVersions.git` already has it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/tools/package-management/nix/default.nix | 26 ++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 1c0e916253c5..abd2596ab0e1 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -5,6 +5,7 @@
   nixDependencies,
   generateSplicesForMkScope,
   fetchFromGitHub,
+  fetchpatch,
   runCommand,
   pkgs,
   pkgsi686Linux,
@@ -150,6 +151,25 @@ let
       test = "shebang.sh";
     }
   ];
+
+  # `libutil` calls `NtCreateFile` and `RtlNtStatusToDosError` without linking
+  # `ntdll`, so it only links with a toolchain that adds `-lntdll` implicitly.
+  # Windows only, so that `nix` is not rebuilt for every other platform.
+  #
+  # Temporary: fixed in https://github.com/NixOS/nix/pull/16306 and backported,
+  # but not yet released. Drop this from each version once its next release,
+  # which will include the backport, is packaged:
+  #
+  # - 2.31: https://github.com/NixOS/nix/pull/16604
+  # - 2.34: https://github.com/NixOS/nix/pull/16607
+  # - 2.35: https://github.com/NixOS/nix/pull/16608
+  windowsPatches = lib.optionals stdenv.hostPlatform.isWindows [
+    (fetchpatch {
+      name = "libutil-link-ntdll-on-windows.patch";
+      url = "https://github.com/NixOS/nix/commit/4b247ec7f961686e60da6f012e4e128e30e8c82f.patch";
+      hash = "sha256-WDx0xknyin7ayQUIA5Zafk2tEySVIVqUZ0RdsQKAN8Q=";
+    })
+  ];
 in
 lib.makeExtensible (
   self:
@@ -167,7 +187,7 @@ lib.makeExtensible (
             hash = "sha256-yAvNBedw4FB+Z5myhfGsnRT8F1QqeEoXGbm7EmTW/Og=";
           };
         }).appendPatches
-          [ ];
+          windowsPatches;
 
       nix_2_31 = addTests "nix_2_31" self.nixComponents_2_31.nix-everything;
 
@@ -183,7 +203,7 @@ lib.makeExtensible (
             hash = "sha256-ZJwg/qG4M1Impy774HKMZ3Hsq7vlBJy7sXl1fI9QDXI=";
           });
         }).appendPatches
-          [ ];
+          windowsPatches;
 
       nix_2_34 = addTests "nix_2_34" self.nixComponents_2_34.nix-everything;
 
@@ -199,7 +219,7 @@ lib.makeExtensible (
             hash = "sha256-qtlx8ywd1qj2ToZTNBunXE7JUajLtw44ja3r7+d47D4=";
           });
         }).appendPatches
-          [ ];
+          windowsPatches;
 
       nix_2_35 = addTests "nix_2_35" self.nixComponents_2_35.nix-everything;
 
