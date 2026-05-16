From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gloox: switched to a subinplace
Date: Sat, 16 May 2026 02:32:37 +0000
Message-ID: <520703.patch.cb25efc174d4@nixpkgs.nixlore.dev>
In-Reply-To: <520703@nixpkgs.nixlore.dev>
References: <520703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520703/commits/cb25efc174d49bbbb68642b74de5d60187837eca
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we love failiblity
---
 pkgs/by-name/gl/gloox/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/gloox/package.nix b/pkgs/by-name/gl/gloox/package.nix
index 5c630b209795..f81fadc6d8f5 100644
--- a/pkgs/by-name/gl/gloox/package.nix
+++ b/pkgs/by-name/gl/gloox/package.nix
@@ -30,9 +30,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   # needed since gcc12
   postPatch = ''
-    sed '1i#include <ctime>' -i \
-      src/tests/{tag/tag_perf.cpp,zlib/zlib_perf.cpp} \
-      src/examples/*.cpp
+    substituteInPlace \
+      src/tests/tag/tag_perf.cpp \
+      src/tests/zlib/zlib_perf.cpp \
+      --replace-fail \
+        "#include <sys/time.h>" \
+        $'#include <ctime>\n#include <sys/time.h>'
+
+    substituteInPlace src/examples/*.cpp \
+      --replace-fail \
+        "#include <stdio.h>" \
+        $'#include <ctime>\n#include <stdio.h>'
   '';
 
   buildInputs =
