From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcre2: support cross-compiling to WASI
Date: Tue, 10 Mar 2026 08:23:07 +0000
Message-ID: <498482.patch.a23757ca6969@nixpkgs.nixlore.dev>
In-Reply-To: <498482@nixpkgs.nixlore.dev>
References: <498482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498482/commits/a23757ca696931f0ce7a7151dd786c2bdfd8351c
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre2/default.nix       | 14 +++++++++++++-
 .../libraries/pcre2/wasi-disable-rlimit.patch      | 12 ++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/pcre2/wasi-disable-rlimit.patch

diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
index 88d6cedb39f5..0b47d5006f51 100644
--- a/pkgs/development/libraries/pcre2/default.nix
+++ b/pkgs/development/libraries/pcre2/default.nix
@@ -17,8 +17,17 @@ stdenv.mkDerivation rec {
     hash = "sha256-FfvFq6a+7gsXrssEYCrjlDI5OroevY45t8q/fbiDKZ8=";
   };
 
+  patches = lib.optionals stdenv.hostPlatform.isWasi [
+    ./wasi-disable-rlimit.patch
+  ];
+
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isWasi {
+    NIX_CFLAGS_COMPILE = "-D_WASI_EMULATED_PROCESS_CLOCKS";
+    NIX_LDFLAGS = "-lwasi-emulated-process-clocks";
+  };
+
   configureFlags = [
     "--enable-pcre2-16"
     "--enable-pcre2-32"
@@ -26,7 +35,10 @@ stdenv.mkDerivation rec {
     "--enable-jit=${if stdenv.hostPlatform.isS390x then "no" else "auto"}"
   ]
   # fix pcre jit in systemd units that set MemoryDenyWriteExecute=true like gitea
-  ++ lib.optional withJitSealloc "--enable-jit-sealloc";
+  ++ lib.optional withJitSealloc "--enable-jit-sealloc"
+  ++ lib.optionals stdenv.hostPlatform.isWasi [
+    "--disable-pcre2grep-callout-fork"
+  ];
 
   outputs = [
     "bin"
diff --git a/pkgs/development/libraries/pcre2/wasi-disable-rlimit.patch b/pkgs/development/libraries/pcre2/wasi-disable-rlimit.patch
new file mode 100644
index 000000000000..7f92b55ff2cd
--- /dev/null
+++ b/pkgs/development/libraries/pcre2/wasi-disable-rlimit.patch
@@ -0,0 +1,12 @@
+diff --git a/src/pcre2test.c b/src/pcre2test.c
+index 1234567..abcdefg 100644
+--- a/src/pcre2test.c
++++ b/src/pcre2test.c
+@@ -9620,7 +9620,7 @@ else if (strcmp(arg, "-S") == 0 && argc > 2 &&
+       ((uli = strtoul(argv[op+1], &endptr, 10)), *endptr == 0))
+     {
+-#if defined(_WIN32) || defined(WIN32) || defined(__HAIKU__) || defined(NATIVE_ZOS) || defined(__VMS)
++#if defined(_WIN32) || defined(WIN32) || defined(__HAIKU__) || defined(NATIVE_ZOS) || defined(__VMS) || defined(__wasi__)
+     fprintf(stderr, "pcre2test: -S is not supported on this OS\n");
+     exit(1);
+ #else
