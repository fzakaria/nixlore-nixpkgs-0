From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: fix GFortran build after `-fmacro-prefix-map` changes
Date: Fri, 08 Aug 2025 13:56:36 +0000
Message-ID: <432017.patch.806fbc8bf3b5@nixpkgs.nixlore.dev>
In-Reply-To: <432017@nixpkgs.nixlore.dev>
References: <432017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432017/commits/806fbc8bf3b567bdf202b97500211fdc4e05b4c3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like these are getting passed down to GFortran, which causes
errors. I don’t know if these flags are load‐bearing for anything
else, though.
---
 pkgs/development/compilers/gcc/common/builder.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 7080666572d6..be4e4148e3ee 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -141,7 +141,6 @@ originalAttrs:
 
               "CFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
               "CXXFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
-              "FLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
 
               # It seems there is a bug in GCC 5
               #"CFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
@@ -149,7 +148,6 @@ originalAttrs:
 
               "CFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
               "CXXFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
-              "FLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
           )
 
           if test -z "''${targetConfig-}"; then
