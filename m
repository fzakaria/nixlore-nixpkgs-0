From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbmc: fix build with GCC 16
Date: Thu, 01 Oct 2026 08:05:38 +0000
Message-ID: <568925.patch.629ccfd2482d@nixpkgs.nixlore.dev>
In-Reply-To: <568925@nixpkgs.nixlore.dev>
References: <568925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568925/commits/629ccfd2482d218e6b78189a980597a549e01f37
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 reports -Wunused-but-set-variable, -Wsfinae-incomplete and
-Warray-bounds warnings in cbmc 6.11.0, which fail the build under
-Werror.

Signed-off-by: Matthias J. Kannwischer <matthias@zerorisc.com>
---
 pkgs/by-name/cb/cbmc/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
index 6989b07e0644..720fb78f66ce 100644
--- a/pkgs/by-name/cb/cbmc/package.nix
+++ b/pkgs/by-name/cb/cbmc/package.nix
@@ -94,6 +94,11 @@ stdenv.mkDerivation (finalAttrs: {
       # fix "first argument in call to 'memset' is a pointer to non-trivially copyable type"
       "-Wno-error=nontrivial-memcall"
     ]
+    ++ lib.optionals stdenv.cc.isGNU [
+      "-Wno-error=unused-but-set-variable"
+      "-Wno-error=sfinae-incomplete"
+      "-Wno-error=array-bounds"
+    ]
   );
 
   # TODO: add jbmc support
@@ -119,7 +124,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Bounded Model Checker for C and C++ programs";
     homepage = "http://www.cprover.org/cbmc/";
     license = lib.licenses.bsdOriginal;
-    maintainers = with lib.maintainers; [ jiegec ];
+    maintainers = with lib.maintainers; [
+      jiegec
+      mkannwischer
+    ];
     platforms = lib.platforms.unix;
   };
 })
