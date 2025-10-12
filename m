From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlink: fix build with cmake4
Date: Sun, 12 Oct 2025 13:35:00 +0000
Message-ID: <451347.patch.7b418c43112e@nixpkgs.nixlore.dev>
In-Reply-To: <451347@nixpkgs.nixlore.dev>
References: <451347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451347/commits/7b418c43112e863c0e89a25597ec489bdd5c3147
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlink/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xl/xlink/package.nix b/pkgs/by-name/xl/xlink/package.nix
index de021dd3fa94..4b0ba60a0fd8 100644
--- a/pkgs/by-name/xl/xlink/package.nix
+++ b/pkgs/by-name/xl/xlink/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   libusb1,
@@ -26,6 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
   # Remove CMake Hunter package manager - needs network connection
   patches = [
     ./001-remove-hunter.patch
+    # Bump CMakeLists.txt to 3.10
+    (fetchpatch {
+      url = "https://github.com/luxonis/XLink/commit/160c6c918c07e28a6a8c5c080a257f7619223304.patch?full_index=1";
+      hash = "sha256-1VMCteJf/an20fI3UTT/X9cH96dCxPRQolfN+e+6jnU=";
+    })
   ];
 
   nativeBuildInputs = [
