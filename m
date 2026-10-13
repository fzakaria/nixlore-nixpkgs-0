From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openssl: use new windres wrapper
Date: Tue, 13 Oct 2026 15:51:11 +0000
Message-ID: <573638.patch.ef9438c1f2b5@nixpkgs.nixlore.dev>
In-Reply-To: <573638@nixpkgs.nixlore.dev>
References: <573638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573638/commits/ef9438c1f2b58dadbad14365e20c65931e86fcec
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround for using the correctly wrapped clang command is no
longer necessary, so drop the workaround
---
 pkgs/development/libraries/openssl/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 3018f0c415ff..a5913b831baa 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -251,13 +251,6 @@ let
         # conflicting flags.
         "CFLAGS=-march=${stdenv.hostPlatform.gcc.arch}"
       ]
-      # llvm-rc (acting as windres) searches PATH for an unprefixed `clang` to
-      # preprocess .rc files, which finds the unwrapped compiler lacking the
-      # mingw-w64 include paths. Point it at the wrapped cross compiler instead.
-      ++ lib.optional (stdenv.hostPlatform.isMinGW && stdenv.cc.bintools.isLLVM) (
-        "RCFLAGS=--preprocessor=${stdenv.cc.targetPrefix}clang"
-        + " --preprocessor-arg=-E --preprocessor-arg=-xc --preprocessor-arg=-DRC_INVOKED"
-      )
       # tests are not being installed, it makes no sense
       # to build them if check is disabled, e.g. on cross.
       ++ lib.optional (!finalAttrs.finalPackage.doCheck) "disable-tests";
