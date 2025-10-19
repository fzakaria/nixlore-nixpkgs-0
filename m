From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsync: fix build with cmake4
Date: Sun, 19 Oct 2025 05:45:30 +0000
Message-ID: <453437.patch.cb7cf9d1923a@nixpkgs.nixlore.dev>
In-Reply-To: <453437@nixpkgs.nixlore.dev>
References: <453437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453437/commits/cb7cf9d1923abbe9e0f11223b075fc1c44f18e36
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsync/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ns/nsync/package.nix b/pkgs/by-name/ns/nsync/package.nix
index 316775124b44..601376952bd6 100644
--- a/pkgs/by-name/ns/nsync/package.nix
+++ b/pkgs/by-name/ns/nsync/package.nix
@@ -16,6 +16,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-RAwrS8Vz5fZwZRvF4OQfn8Ls11S8OIV2TmJpNrBE4MI=";
   };
 
+  postPatch = ''
+    # CMake 3.0 is deprecated and is no longer supported by CMake > 4
+    # inline of https://github.com/google/nsync/pull/27
+    substituteInPlace CMakeLists.txt \
+     --replace-fail "cmake_minimum_required (VERSION 2.8.12)" \
+       "cmake_minimum_required (VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   # Needed for case-insensitive filesystems like on macOS
