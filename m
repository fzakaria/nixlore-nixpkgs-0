From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-fhsenv-bubblewrap: fix /usr/lib to point to /usr/lib32 on i686-linux
Date: Sat, 06 Dec 2025 21:20:16 +0000
Message-ID: <468536.patch.d151f99d0f0c@nixpkgs.nixlore.dev>
In-Reply-To: <468536@nixpkgs.nixlore.dev>
References: <468536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468536/commits/d151f99d0f0c460b2f5344c58a4e1b759b7dffcd
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change buildFHSEnv on "i686-linux" tries to link
/usr/lib to /usr/lib64. This causes problems for packages that assume
that /usr/lib contains actual libraries (like vanilla gcc build).

On "i686-linux" most libraries go to /usr/lib32. /usr/lib64 is virtually
empty (it should be completely, but let's leave it for another day).

As a result /usr/lib contains none of the expected libraries and FHS
programs fails to find them.

THe change makes "lib" dependent on `system` target.

Tested the change by building `gcc` on `x86_64-linux` and `i686-linux`.
Both still pass the build.
---
 .../build-fhsenv-bubblewrap/buildFHSEnv.nix              | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
index b85cd9a04a6c..8bfd18461a18 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
@@ -46,6 +46,13 @@ let
 
   # "use of glibc_multi is only supported on x86_64-linux"
   isMultiBuild = multiArch && stdenv.system == "x86_64-linux";
+  # What should lib be linked to: lib32 or lib64?
+  defaultLib =
+    {
+      "i686-linux" = "lib32";
+      "x86_64-linux" = "lib64";
+    }
+    .${stdenv.system} or (throw "Please expand list of system with defaultLib for '${stdenv.system}'");
 
   # list of packages (usually programs) which match the host's architecture
   # (which includes stuff from multiPkgs)
@@ -229,7 +236,7 @@ let
         ln -s /usr/lib $out/lib
         ln -s /usr/lib32 $out/lib32
         ln -s /usr/lib64 $out/lib64
-        ln -s /usr/lib64 $out/usr/lib
+        ln -s /usr/${defaultLib} $out/usr/lib
         ln -s /usr/libexec $out/libexec
 
         # symlink 32-bit ld-linux so it's visible in /lib
