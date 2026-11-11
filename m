From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libopenshot: fix build with abseil 2026
Date: Wed, 11 Nov 2026 14:34:49 +0000
Message-ID: <586749.patch.b7dd7e05c8e0@nixpkgs.nixlore.dev>
In-Reply-To: <586749@nixpkgs.nixlore.dev>
References: <586749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586749/commits/b7dd7e05c8e017553c0247226a649451492a30fd
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

abseil is built with C++20 and its headers use `std::partial_ordering`, but libopenshot compiles with C++17, so every file including protobuf's headers fails. The effects also define their own `lerp`, which is ambiguous with `std::lerp` in C++20.

Build with C++20 and rename the local `lerp` helpers.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/li/libopenshot/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libopenshot/package.nix b/pkgs/by-name/li/libopenshot/package.nix
index 44505c50c073..3e67fe91780e 100644
--- a/pkgs/by-name/li/libopenshot/package.nix
+++ b/pkgs/by-name/li/libopenshot/package.nix
@@ -42,6 +42,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./0001-link-magickcore.diff
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "set(CMAKE_CXX_STANDARD 17)" "set(CMAKE_CXX_STANDARD 20)"
+    sed -i 's/\blerp(/lerp_(/g' src/effects/{AnalogTape,DenoiseImage,FilmGrain}.cpp
+  '';
+
   nativeBuildInputs = [
     cmake
     doxygen
