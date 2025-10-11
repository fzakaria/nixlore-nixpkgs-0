From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gromit-mpx: fix build on CMake 4.0
Date: Sat, 11 Oct 2025 20:27:42 +0000
Message-ID: <451113.patch.b663e5c52f4a@nixpkgs.nixlore.dev>
In-Reply-To: <451113@nixpkgs.nixlore.dev>
References: <451113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451113/commits/b663e5c52f4ae4512fa0ababc5fb43ac9f1206c2
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gromit-mpx/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/gr/gromit-mpx/package.nix b/pkgs/by-name/gr/gromit-mpx/package.nix
index 26ffbe98473e..e76f80fa95f1 100644
--- a/pkgs/by-name/gr/gromit-mpx/package.nix
+++ b/pkgs/by-name/gr/gromit-mpx/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   pkg-config,
   gtk3,
@@ -30,6 +31,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-jHw4V2ZvfpT3PUihe/O+9BPsv+udFg5seMbYmxOz8Yk=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/bk138/gromit-mpx/commit/e3b501d497374da083b97d0b3bbd40c5c766d2d1.patch?full_index=1";
+      hash = "sha256-MJFwwYuvIZeLJBi4p/JQ6qJo6fntj2Q7y+ufap/MGdY=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
