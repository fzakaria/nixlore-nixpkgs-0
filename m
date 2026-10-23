From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] valgrind: enable strictDeps
Date: Fri, 23 Oct 2026 12:01:33 +0000
Message-ID: <577819.patch.f608e000fb17@nixpkgs.nixlore.dev>
In-Reply-To: <577819@nixpkgs.nixlore.dev>
References: <577819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577819/commits/f608e000fb17f01a951ed3060dcc9cd967b0fc5d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valgrind/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index 5d35de4c81d2..c0e6f19ce826 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -6,6 +6,7 @@
   autoreconfHook,
   perl,
   gdb,
+  bashNonInteractive,
   writeScript,
 }:
 
@@ -55,19 +56,23 @@ stdenv.mkDerivation rec {
     "stackprotector"
   ];
 
-  # GDB is needed to provide a sane default for `--db-command'.
   # Perl is needed for `callgrind_{annotate,control}'.
   buildInputs = [
-    gdb
     perl
+    bashNonInteractive
   ];
 
   # Perl is also a native build input.
+  # GDB is needed to provide a sane default for `--db-command',
+  # but it can be null (e.g. for valgrind-light).
   nativeBuildInputs = [
     autoreconfHook
     perl
+    gdb
   ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
   separateDebugInfo = stdenv.hostPlatform.isLinux;
 
