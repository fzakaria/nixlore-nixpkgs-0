From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] bash: Drop gcc-15 compatibility workaround for bash-5.2
Date: Thu, 31 Jul 2025 00:44:18 +0000
Message-ID: <429719.patch.27a63981b7d5@nixpkgs.nixlore.dev>
In-Reply-To: <429719@nixpkgs.nixlore.dev>
References: <429719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429719/commits/27a63981b7d545358c6a543f994e3163a49e2d3b
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bash=5.3 does not need it.
---
 pkgs/shells/bash/5.nix | 29 ++++-------------------------
 1 file changed, 4 insertions(+), 25 deletions(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 03761110b942..9a4e81572852 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -127,31 +127,10 @@ lib.warnIf (withDocs != null)
 
     enableParallelBuilding = true;
 
-    makeFlags =
-      lib.optionals stdenv.hostPlatform.isCygwin [
-        "LOCAL_LDFLAGS=-Wl,--export-all,--out-implib,libbash.dll.a"
-        "SHOBJ_LIBS=-lbash"
-      ]
-      # GNU Bash extensively uses function prototypes with unspecified signature, like
-      #
-      #     extern void add_unwind_protect ()
-      #
-      # to implicitly cast all kinds of word-sized arguments. GCC-15 switched C standard
-      # from gnu17 to gnu23, which changed the meaning of the prototype above to
-      #
-      #     extern void add_unwind_protect (void)
-      #
-      # Note that Bash 5.3, quoting the release announcement:
-      #
-      # > The source code has been updated for C23 conformance. This means that bash
-      # > will no longer compile with K&R-style C compilers.
-      #
-      # So this workaround won't be necessary after upgrade to bash=5.3.
-      #
-      # => https://lists.gnu.org/archive/html/bug-bash/2025-07/msg00005.html
-      #
-      #      ~kaction 2025-07-19
-      ++ [ "LOCAL_CFLAGS=-std=c99" ];
+    makeFlags = lib.optionals stdenv.hostPlatform.isCygwin [
+      "LOCAL_LDFLAGS=-Wl,--export-all,--out-implib,libbash.dll.a"
+      "SHOBJ_LIBS=-lbash"
+    ];
 
     nativeCheckInputs = [ util-linux ];
     doCheck = false; # dependency cycle, needs to be interactive
