From: "7FM" <41307817+7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: drop gcc-unwrapped
Date: Thu, 27 Aug 2026 18:58:06 +0000
Message-ID: <557126.patch.48a1f74d2ccc@nixpkgs.nixlore.dev>
In-Reply-To: <557126@nixpkgs.nixlore.dev>
References: <557126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557126/commits/48a1f74d2ccc7b48cc6b798a2059e8f70cd2fc3f
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc-unwrapped`'s default output only ships `libstdc++.a`; the shared
`libstdc++.so` lives in its `lib` output. Having the default output in
`buildInputs` puts that static archive on the linker search path, so
`-lstdc++` resolves to it and a second, complete copy of libstdc++ is
linked into the executable.

Because this is an executable, those symbols land in `.dynsym` and
interpose over the `libstdc++.so.6` that every shared library in the
process uses. The result is two sets of `std::locale` facet ids and two
allocator states, so an object allocated by one copy can be freed by the
other. Any dlopen'd library that touches a locale can trip over this; in
practice the proprietary Bambu networking plugin does, a few seconds
after startup:

  #4 malloc_printerr             (libc.so.6)
  #6 std::locale::_Impl::~_Impl  (.orca-slicer-wrapped)
  #7 std::locale::~locale        (libstdc++.so.6)
  #8 libbambu_networking_02.03.00.62.so

  free(): invalid size

The dependency is vestigial. It was added in aa1203429f56 ("orca-slicer:
fix gcc14"), when the package stopped being an override of bambu-studio
-- which has never had it -- and clangStdenv already provides libstdc++
via the compiler wrapper. Dropping it leaves the installed file list and
the runtime closure unchanged, makes `libstdc++.so.6` a proper DT_NEEDED
entry again, and takes the number of libstdc++ symbols defined by the
executable from 3401 down to 189.

Fixes: https://github.com/NixOS/nixpkgs/issues/543013

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/or/orca-slicer/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 50cbdeffc260..6675fe6ac713 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -16,7 +16,6 @@
   eigen_5,
   expat,
   ffmpeg,
-  gcc-unwrapped,
   glew,
   glfw,
   glib,
@@ -102,7 +101,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     eigen_5
     expat
     ffmpeg
-    gcc-unwrapped
     glew
     glfw
     glib
