From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasilibc: 32 -> 34
Date: Sun, 25 Oct 2026 21:19:49 +0000
Message-ID: <578984.patch.43d4b7884b99@nixpkgs.nixlore.dev>
In-Reply-To: <578984@nixpkgs.nixlore.dev>
References: <578984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578984/commits/43d4b7884b9914c500dee5ae1baf3624171657a3
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/WebAssembly/wasi-sdk/releases/tag/wasi-sdk-34

This version fixes 2 problems that stop gnulib from compiling:

- `<stdio.h>` declares `flockfile` and `funlockfile` without `_REENTRANT`. Before, it defined `_POSIX_THREAD_SAFE_FUNCTIONS` but did not declare these functions.
- `<fcntl.h>` defines `F_DUPFD`. Before, gnulib used its own value for `F_DUPFD`, which was the same as `F_GETFD`.

Update the patch that removes the `wit-bindgen` and `wkg` version checks.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 .../wa/wasilibc/0000-relax-version-bounds.patch  | 16 ++++++++--------
 pkgs/by-name/wa/wasilibc/package.nix             |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wa/wasilibc/0000-relax-version-bounds.patch b/pkgs/by-name/wa/wasilibc/0000-relax-version-bounds.patch
index 3a11547a763e..acf11de08c22 100644
--- a/pkgs/by-name/wa/wasilibc/0000-relax-version-bounds.patch
+++ b/pkgs/by-name/wa/wasilibc/0000-relax-version-bounds.patch
@@ -8,30 +8,30 @@ Committer: Sam Pointon <sampointon@gmail.com> (2026-06-17 09:27:26)
     Nixpkgs has more recent versions of these, and they work fine.
 
 diff --git a/cmake/bindings.cmake b/cmake/bindings.cmake
-index a629ecd006..14fdb8aed3 100644
+index edc5d02ec9cbab89a5be934046b2f32a540e98c3..39b99b52ada15ff4ad715b44844735eea5564c8d 100644
 --- a/cmake/bindings.cmake
 +++ b/cmake/bindings.cmake
-@@ -15,10 +15,6 @@
+@@ -15,10 +15,6 @@ if(WIT_BINDGEN_EXECUTABLE)
      OUTPUT_VARIABLE WIT_BINDGEN_VERSION
      OUTPUT_STRIP_TRAILING_WHITESPACE)
  
--  if (NOT (WIT_BINDGEN_VERSION MATCHES "0\\.53\\.1"))
--    message(WARNING "wit-bindgen version 0.53.1 is required, found: ${WIT_BINDGEN_VERSION}")
+-  if (NOT (WIT_BINDGEN_VERSION MATCHES "0\\.60\\.0"))
+-    message(WARNING "wit-bindgen version 0.60.0 is required, found: ${WIT_BINDGEN_VERSION}")
 -    set(WIT_BINDGEN_EXECUTABLE "")
 -  endif()
  endif()
  
  if (NOT WIT_BINDGEN_EXECUTABLE)
 diff --git a/cmake/wasi-wits.cmake b/cmake/wasi-wits.cmake
-index e21ab0258d..d72ed9bcc2 100644
+index 18cc127f251e65bc5cd2c130a6a86f36909b3ce7..9b25cdbc8dde20ab8f57811364af1c0e333bd083 100644
 --- a/cmake/wasi-wits.cmake
 +++ b/cmake/wasi-wits.cmake
-@@ -12,10 +12,6 @@
+@@ -12,10 +12,6 @@ if(WKG_EXECUTABLE)
      OUTPUT_VARIABLE WKG_VERSION
      OUTPUT_STRIP_TRAILING_WHITESPACE)
  
--  if (NOT (WKG_VERSION MATCHES "0\\.13\\.0"))
--    message(WARNING "wkg version 0.13.0 is required, found: ${WKG_VERSION}")
+-  if (NOT (WKG_VERSION MATCHES "0\\.15\\.0"))
+-    message(WARNING "wkg version 0.15.0 is required, found: ${WKG_VERSION}")
 -    set(WKG_EXECUTABLE "")
 -  endif()
  endif()
diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
index 7441969f2190..0cc467800e42 100644
--- a/pkgs/by-name/wa/wasilibc/package.nix
+++ b/pkgs/by-name/wa/wasilibc/package.nix
@@ -24,7 +24,7 @@ let
 in
 stdenvNoLibc.mkDerivation (finalAttrs: {
   pname = "wasilibc";
-  version = "32";
+  version = "34";
 
   __structuredAttrs = true;
 
@@ -32,7 +32,7 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
     owner = "WebAssembly";
     repo = "wasi-libc";
     tag = "wasi-sdk-${finalAttrs.version}";
-    hash = "sha256-7SL/205NkcbJvGsNYX3tjOjwM418y7z0QCUe4WDu4ls=";
+    hash = "sha256-eEXLBbh5lNvvf8M846BaBliV9qYc+nvNeAgbWYFs3MA=";
     # We don't use `fetchSubmodules` here to avoid a cycle between `gitMinimal` -> `rustc` -> LLVM -> bintools -> rustc
   };
 
