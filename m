From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcomicbook: fix build issue with CMake 4
Date: Mon, 13 Oct 2025 03:42:50 +0000
Message-ID: <451544.patch.5265b295f489@nixpkgs.nixlore.dev>
In-Reply-To: <451544@nixpkgs.nixlore.dev>
References: <451544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451544/commits/5265b295f489a47a8d4110e2704b13071025b012
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de># This is a combination of 2 commits.
---
 pkgs/by-name/qc/qcomicbook/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/qc/qcomicbook/package.nix b/pkgs/by-name/qc/qcomicbook/package.nix
index 80be53583a9c..946905c34f0b 100644
--- a/pkgs/by-name/qc/qcomicbook/package.nix
+++ b/pkgs/by-name/qc/qcomicbook/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   libsForQt5,
@@ -18,6 +19,15 @@ stdenv.mkDerivation rec {
     sha256 = "1b769lp6gfwds4jb2g7ymhdm9c06zg57zpyz3zpdb40w07zfsjzv";
   };
 
+  patches = [
+    # https://github.com/stolowski/QComicBook/pull/45
+    (fetchpatch {
+      name = "cmake-4-compatibility.patch";
+      url = "https://github.com/stolowski/QComicBook/commit/424a188f63171842ce8fad86fa85c4e03e405618.patch?full_index=1";
+      hash = "sha256-q0X2i21JgtBfRfyMGpuUyB9GtIiWiFo6IWME6EBMSwk=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
