From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.skia-pathops: drop x86_64-darwin patches
Date: Fri, 21 Aug 2026 15:50:50 +0000
Message-ID: <555112.patch.71ad6db3548e@nixpkgs.nixlore.dev>
In-Reply-To: <555112@nixpkgs.nixlore.dev>
References: <555112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555112/commits/71ad6db3548e7c3d3f4bd671cf0a423856500e90
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skia-pathops/default.nix         | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/skia-pathops/default.nix b/pkgs/development/python-modules/skia-pathops/default.nix
index e48000da4136..2d24093d81b1 100644
--- a/pkgs/development/python-modules/skia-pathops/default.nix
+++ b/pkgs/development/python-modules/skia-pathops/default.nix
@@ -47,18 +47,7 @@ buildPythonPackage rec {
       --replace "-mthumb" ""
     substituteInPlace src/cpp/skia-builder/skia/src/core/SkOpts.cpp \
       --replace "defined(SK_CPU_ARM64)" "0"
-  ''
-  +
-    lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) # old compiler?
-      ''
-        patch -p1 <<EOF
-        --- a/src/cpp/skia-builder/skia/include/private/base/SkTArray.h
-        +++ b/src/cpp/skia-builder/skia/include/private/base/SkTArray.h
-        @@ -492 +492 @@:
-        -    static constexpr int kMaxCapacity = SkToInt(std::min(SIZE_MAX / sizeof(T), (size_t)INT_MAX));
-        +    static constexpr int kMaxCapacity = SkToInt(std::min<size_t>(SIZE_MAX / sizeof(T), (size_t)INT_MAX));
-        EOF
-      '';
+  '';
 
   build-system = [
     cython
