From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynamips: fix build with CMake 4
Date: Sat, 11 Oct 2025 20:55:12 +0000
Message-ID: <451121.patch.c6521a17e339@nixpkgs.nixlore.dev>
In-Reply-To: <451121@nixpkgs.nixlore.dev>
References: <451121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451121/commits/c6521a17e339e5c93ca88ce63c62da0ecef865aa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dynamips/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/dy/dynamips/package.nix b/pkgs/by-name/dy/dynamips/package.nix
index baf34a98f0a5..cd4699600a19 100644
--- a/pkgs/by-name/dy/dynamips/package.nix
+++ b/pkgs/by-name/dy/dynamips/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   cmake,
   fetchFromGitHub,
+  fetchpatch,
   libelf,
   libpcap,
   nix-update-script,
@@ -19,6 +20,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-+h+WsZ/QrDd+dNrR6CJb2uMG+vbUvK8GTxFJZOxknL0=";
   };
 
+  patches = [
+    # https://github.com/GNS3/dynamips/issues/305
+    (fetchpatch {
+      name = "cmake4-compat.patch";
+      url = "https://github.com/GNS3/dynamips/commit/fdbbb7d3887eaa5b024bbcbcc14215f420a7e989.patch";
+      hash = "sha256-CbiPGrIqn9KGnZEPUw7LiH8dkqzjfu4UxW1f7Fzbwro=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
