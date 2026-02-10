From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unpaper: enable tests
Date: Tue, 10 Feb 2026 09:29:06 +0000
Message-ID: <489012.patch.bca32d6c045e@nixpkgs.nixlore.dev>
In-Reply-To: <489012@nixpkgs.nixlore.dev>
References: <489012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489012/commits/bca32d6c045e9fc66a052163b81376bb7eb71f29
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unpaper/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/un/unpaper/package.nix b/pkgs/by-name/un/unpaper/package.nix
index ce818f072032..0d1702934743 100644
--- a/pkgs/by-name/un/unpaper/package.nix
+++ b/pkgs/by-name/un/unpaper/package.nix
@@ -17,6 +17,7 @@
 
   # tests
   nixosTests,
+  python3Packages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,6 +46,21 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg-headless
   ];
 
+  nativeCheckInputs = with python3Packages; [
+    pytest
+    pytest-xdist
+    pillow
+  ];
+
+  doCheck = true;
+
+  # Tests take quite a long time
+  # Using pytest-xdist, we launch multiple workers
+  # Restrict to max 6 to avoid having a large number of idlers
+  preCheck = ''
+    mesonCheckFlagsArray+=(--test-args "--numprocesses=auto --maxprocesses=6")
+  '';
+
   passthru.tests = {
     inherit (nixosTests) paperless;
   };
