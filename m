From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] perl: avoid leaking build coreutils when cross-building with canExecute
Date: Sat, 28 Nov 2026 18:28:39 +0000
Message-ID: <594667.patch.98f26726c0df@nixpkgs.nixlore.dev>
In-Reply-To: <594667@nixpkgs.nixlore.dev>
References: <594667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594667/commits/98f26726c0df67286c434f92c2b2a9d2ec5732b7
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/perl/interpreter.nix            | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 2be556cb801f..de117fb02fc9 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -141,10 +141,12 @@ stdenv.mkDerivation (
     # bootstrap tools when building bootstrap perl.
     postPatch =
       (
-        if crossCompiling then
+        if !lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform then
           ''
             substituteInPlace dist/PathTools/Cwd.pm \
               --replace "/bin/pwd" '${coreutils}/bin/pwd'
+          ''
+          + lib.optionalString crossCompiling ''
             substituteInPlace cnf/configure_tool.sh --replace "cc -E -P" "cc -E"
           ''
         else
@@ -345,6 +347,18 @@ stdenv.mkDerivation (
         }" /no-such-path \
         --replace "$man" /no-such-path
     ''
+    +
+      lib.optionalString (!crossCompiling && !lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)
+        ''
+          # Configure records build-platform coreutils paths (uname, ln, rm) when
+          # buildPlatform can execute hostPlatform binaries (e.g. x86_64 glibc -> musl).
+          # Rewrite them to host-platform coreutils so build libc does not leak into
+          # the runtime closure.
+          substituteInPlace \
+            "$out"/lib/perl5/*/*/Config_heavy.pl \
+            "$out"/lib/perl5/*/*/CORE/config.h \
+            --replace-quiet "${buildPackages.coreutils}" "${coreutils}"
+        ''
     + lib.optionalString crossCompiling ''
       mkdir -p $mini/lib/perl5/cross_perl/${version}
       for dir in cnf/{stub,cpan}; do
