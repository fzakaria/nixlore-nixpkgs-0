From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] darwin.dyld: drop `x86_64-darwin` support
Date: Fri, 26 Jun 2026 06:53:13 +0000
Message-ID: <535508.patch.08b44da1274f@nixpkgs.nixlore.dev>
In-Reply-To: <535508@nixpkgs.nixlore.dev>
References: <535508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535508/commits/08b44da1274f60c609613d5d92a2b307c6b41f7f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/dy/dyld/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix b/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
index 27ae0af42ab1..9a2cd1afa6ea 100644
--- a/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
+++ b/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
@@ -35,13 +35,8 @@ let
         '${Libc}/include/_bounds.h'
 
       mkdir -p "$out/include/System"
-      for dir in arm i386 machine; do
-        mkdir -p "$out/include/$dir"
-        for file in '${xnu}/osfmk/'$dir/*; do
-          name=$(basename "$file")
-          # Skip copying `endian.h` because it conflicts with the SDK, breaking the build on x86_64-darwin.
-          test "$name" != endian.h && cp -r "$file" "$out/include/$dir/$name"
-        done
+      for dir in arm machine; do
+        cp -r '${xnu}/osfmk/'$dir "$out/include/$dir"
         ln -s "$out/include/$dir" "$out/include/System/$dir"
       done
 
