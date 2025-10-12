From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direwolf: fix build with cmake 4
Date: Sun, 12 Oct 2025 19:13:12 +0000
Message-ID: <451439.patch.ffe2533248d0@nixpkgs.nixlore.dev>
In-Reply-To: <451439@nixpkgs.nixlore.dev>
References: <451439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451439/commits/ffe2533248d0591744cca9eaa52b6c8e3dde917c
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/direwolf/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/radio/direwolf/default.nix b/pkgs/applications/radio/direwolf/default.nix
index 487b96445f79..ef11484bb423 100644
--- a/pkgs/applications/radio/direwolf/default.nix
+++ b/pkgs/applications/radio/direwolf/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   alsa-lib,
   gpsd,
@@ -28,6 +29,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-Vbxc6a6CK+wrBfs15dtjfRa1LJDKKyHMrg8tqsF7EX4=";
   };
 
+  patches = [
+    # Fix the build with CMake 4.
+    (fetchpatch {
+      url = "https://github.com/wb2osz/direwolf/commit/c499496bbc237d0efdcacec5786607f5e17c1c7e.patch";
+      hash = "sha256-/gKi5dswMQM2nGHS3P72gAcHaT0nEF9O91heF8xmy2Y=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     udevCheckHook
