From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/44] opencode: drop bundled Windows executables from node_modules
Date: Sat, 07 Nov 2026 05:36:49 +0000
Message-ID: <584289.patch.b42fae91464f@nixpkgs.nixlore.dev>
In-Reply-To: <584289@nixpkgs.nixlore.dev>
References: <584289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584289/commits/b42fae91464f72745aca47ed9b63cb55304a4e16
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The node_modules fixed-output derivation runs "bun install --os=*", so it
fetches every platform variant of each dependency, including Windows
executables such as 7zip-bin's 7za.exe, esbuild.exe, turbo.exe, and tsgo.exe.
opencode targets only Linux and Darwin (meta.platforms), so these files are
never executed.

Deleting them keeps the output reproducible on hosts whose security endpoint
agents scan the store. On managed macOS, the bundled 7za.exe is quarantined
for a known vulnerability and the scanner intermittently blocks reading the
.exe files during the install phase copy, which produces nondeterministic
fixed-output hash mismatches. Removing the executables is host independent, so
the derivation keeps its single outputHash.

Restricting --os cannot replace this: 7zip-bin declares no os field and ships
win/, mac/, and linux/ in one tarball, so bun always unpacks its 7za.exe
regardless of --os.

Fix https://github.com/NixOS/nixpkgs/issues/549496.

Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
(cherry picked from commit d07339e1b1461135f5c8d2d238151cf018d2db29)
---
 pkgs/by-name/op/opencode/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index dc47879e1846..ebf29613aafe 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -73,13 +73,20 @@ stdenv.mkDerivation (finalAttrs: {
       mkdir -p $out
       find . -type d -name node_modules -exec cp -R --parents {} $out \;
 
+      # opencode targets only Linux and Darwin (see meta.platforms), so the
+      # Windows executables that "bun install --os=*" fetches are never
+      # executed. Dropping them keeps the output reproducible on hosts whose
+      # security endpoint agents scan the store, and removes the vulnerable
+      # bundled 7za.exe that will be quarantined.
+      find $out -type f -name '*.exe' -delete
+
       runHook postInstall
     '';
 
     # NOTE: Required else we get errors that our fixed-output derivation references store paths
     dontFixup = true;
 
-    outputHash = "sha256-CQGZzD+XP4b452zvocKkdpjGJ2qrnxDhMQ/9846jp9I=";
+    outputHash = "sha256-gb1vgLGiK56A9Xtg71d2J9ct8TJAjDg1A7cOUx0v3cA=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
