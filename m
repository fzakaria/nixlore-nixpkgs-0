From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.systems: add muslArch and return "lib" for libDir on musl
Date: Wed, 25 Nov 2026 16:10:04 +0000
Message-ID: <593146.patch.1c4520a405f1@nixpkgs.nixlore.dev>
In-Reply-To: <593146@nixpkgs.nixlore.dev>
References: <593146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593146/commits/1c4520a405f10ebe697deb8750f4aaccbc39230f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 lib/systems/default.nix | 57 ++++++++++++++++++++++++++++++++++++++++-
 lib/tests/systems.nix   | 31 ++++++++++++++++++++++
 2 files changed, 87 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d83906ae8c99..352a1ea9583d 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -3,6 +3,7 @@
 let
   inherit (lib)
     any
+    elem
     foldl'
     hasInfix
     hasPrefix
@@ -81,6 +82,53 @@ let
   systemToAttrs =
     systemOrArgs: if isAttrs systemOrArgs then systemOrArgs else { system = systemOrArgs; };
 
+  # Matches ARCH/SUBARCH in musl's configure script.
+  # https://git.musl-libc.org/cgit/musl/tree/configure
+  muslArchFor =
+    p:
+    let
+      float = p.gcc.float or p.gcc.float-abi or p.parsed.abi.float or null;
+      sf = optionalString (float == "soft") "-sf";
+      el = optionalString p.isLittleEndian "el";
+    in
+    if p.isx86_32 then
+      "i386"
+    else if p.isx86_64 then
+      "x86_64"
+    else if p.isAarch64 then
+      "aarch64${optionalString p.isBigEndian "_be"}"
+    else if p.isAarch32 then
+      "arm${optionalString p.isBigEndian "eb"}${optionalString (float == "hard") "hf"}"
+    else if p.isPower64 then
+      "powerpc64${optionalString p.isLittleEndian "le"}"
+    else if p.isPower then
+      "powerpc${sf}"
+    else if p.isMips then
+      let
+        base =
+          if p.isMips64n32 then
+            "mipsn32"
+          else if p.isMips64 then
+            "mips64"
+          else
+            "mips";
+        rev = optionalString (elem (p.gcc.arch or "") [
+          "mips32r6"
+          "mips64r6"
+        ]) "r6";
+      in
+      "${base}${rev}${el}${sf}"
+    else if p.isRiscV then
+      "riscv${if p.is64bit then "64" else "32"}${sf}"
+    else if p.isSh4 then
+      "sh${optionalString p.isBigEndian "eb"}"
+    else if p.isLoongArch64 || p.isM68k then
+      "${p.parsed.cpu.name}${sf}"
+    else if p.isMicroBlaze || p.isS390x || p.isOr1k then
+      p.parsed.cpu.name
+    else
+      null;
+
   # Elaborate a `localSystem` or `crossSystem` so that it contains everything
   # necessary.
   #
@@ -231,7 +279,12 @@ let
         # for this platform normally assume.
         libDir =
           if final.isLinux then
-            if final.isx86_64 || final.isMips64 || final.isPower64 then "lib64" else "lib"
+            if final.isMusl then
+              "lib"
+            else if final.isx86_64 || final.isMips64 || final.isPower64 then
+              "lib64"
+            else
+              "lib"
           else
             null;
         extensions = {
@@ -403,6 +456,8 @@ let
 
         darwinArch = parse.darwinArch final.parsed.cpu;
 
+        muslArch = muslArchFor final;
+
         darwinPlatform =
           if final.isMacOS then
             "macos"
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 2e3a82890f47..ab89d4623ecf 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -185,6 +185,37 @@ lib.runTests (
         );
       expected = false;
     };
+
+    test_musl_loader_path = {
+      expr = lib.genAttrs [
+        "x86_64-unknown-linux-musl"
+        "powerpc64le-unknown-linux-musl"
+        "mips64el-unknown-linux-muslabi64"
+      ] (config: with lib.systems.elaborate config; "/${libDir}/ld-musl-${muslArch}.so.1");
+      expected = {
+        "x86_64-unknown-linux-musl" = "/lib/ld-musl-x86_64.so.1";
+        "powerpc64le-unknown-linux-musl" = "/lib/ld-musl-powerpc64le.so.1";
+        "mips64el-unknown-linux-muslabi64" = "/lib/ld-musl-mips64el.so.1";
+      };
+    };
+
+    test_muslArch =
+      let
+        expected = {
+          "i686-unknown-linux-musl" = "i386";
+          "aarch64_be-unknown-linux-musl" = "aarch64_be";
+          "armv6l-unknown-linux-musleabihf" = "armhf";
+          "armv5tel-unknown-linux-musleabi" = "arm";
+          "powerpc64le-unknown-linux-musl" = "powerpc64le";
+          "mipsel-unknown-linux-musl" = "mipsel";
+          "mips64el-unknown-linux-muslabin32" = "mipsn32el";
+          "sh4-unknown-linux-musl" = "sh";
+        };
+      in
+      {
+        expr = lib.mapAttrs (config: _: (lib.systems.elaborate config).muslArch) expected;
+        inherit expected;
+      };
   }
   // {
     # equals.functionNames must list exactly the function-valued attrs of an
