From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nunicode: fix build against CMake >= 4.0
Date: Mon, 29 Sep 2025 13:48:36 +0000
Message-ID: <447182.patch.55b224c9f4ca@nixpkgs.nixlore.dev>
In-Reply-To: <447182@nixpkgs.nixlore.dev>
References: <447182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447182/commits/55b224c9f4ca8b36effb31276d33b0e331b16f62
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nunicode/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/nu/nunicode/package.nix b/pkgs/by-name/nu/nunicode/package.nix
index 0025372fb2eb..e8afc6c0b768 100644
--- a/pkgs/by-name/nu/nunicode/package.nix
+++ b/pkgs/by-name/nu/nunicode/package.nix
@@ -45,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
   # avoid name-clash on case-insensitive filesystems
   cmakeBuildDir = "build-dir";
 
+  cmakeFlags = [
+    # fix compatibility with CMake (https://cmake.org/cmake/help/latest/command/cmake_minimum_required.html)
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "4.0")
+  ];
+
   doCheck = true;
 
   checkPhase = ''
