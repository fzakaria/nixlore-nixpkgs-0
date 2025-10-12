From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windows: fix eval of some packages on linux
Date: Sun, 12 Oct 2025 06:03:43 +0000
Message-ID: <451244.patch.fc2902e627fb@nixpkgs.nixlore.dev>
In-Reply-To: <451244@nixpkgs.nixlore.dev>
References: <451244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451244/commits/fc2902e627fb25a27400f26b4c7d1ca6fa0efb69
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes those packages appear in search
---
 pkgs/os-specific/windows/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
index 98f438554ac0..137a948960b7 100644
--- a/pkgs/os-specific/windows/default.nix
+++ b/pkgs/os-specific/windows/default.nix
@@ -28,8 +28,12 @@ lib.makeScope newScope (
         buildPackages.gccWithoutTargetLibc.override (old: {
           bintools = old.bintools.override {
             libc = pkgs.libc;
+            noLibc = pkgs.libc == null;
+            nativeLibc = false;
           };
           libc = pkgs.libc;
+          noLibc = pkgs.libc == null;
+          nativeLibc = false;
         })
     );
 
