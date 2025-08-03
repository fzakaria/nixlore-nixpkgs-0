From: "undefined" <i@undefined.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mongodb: fix pkgsCross.riscv64.mongodb build
Date: Sun, 03 Aug 2025 09:27:09 +0000
Message-ID: <430577.patch.dc0f4cb25f54@nixpkgs.nixlore.dev>
In-Reply-To: <430577@nixpkgs.nixlore.dev>
References: <430577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430577/commits/dc0f4cb25f54405e818fbe0ed949645478d8885a
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/7.0.nix            | 27 ++++++++++++++++++-
 .../servers/nosql/mongodb/mongodb-riscv.patch | 13 +++++++++
 pkgs/servers/nosql/mongodb/mongodb.nix        |  4 +--
 3 files changed, 41 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/servers/nosql/mongodb/mongodb-riscv.patch

diff --git a/pkgs/servers/nosql/mongodb/7.0.nix b/pkgs/servers/nosql/mongodb/7.0.nix
index cb4bbf53279f..eb9105103595 100644
--- a/pkgs/servers/nosql/mongodb/7.0.nix
+++ b/pkgs/servers/nosql/mongodb/7.0.nix
@@ -7,6 +7,7 @@
   avxSupport ? stdenv.hostPlatform.avxSupport,
   nixosTests,
   lib,
+  fetchFromGitHub,
 }:
 
 let
@@ -35,7 +36,31 @@ buildMongoDB {
     # mongodb-7_0's mozjs uses avx2 instructions
     # https://github.com/GermanAizek/mongodb-without-avx/issues/16
   ]
-  ++ lib.optionals (!avxSupport) [ ./mozjs-noavx.patch ];
+  ++ lib.optionals (!avxSupport) [ ./mozjs-noavx.patch ]
+  ++ lib.optionals (stdenv.hostPlatform.isRiscV64) [
+    # noop `MONGO_YIELD_CORE_FOR_SMT()` macros used in `spin_lock`
+    # otherwise it throws an compilation error (no macro implementation)
+    # A large amount of riscv devices don't have `ZiHintPause` extension
+    # using hardcoded `.4byte 0x100000F` instruction might work
+    # but it's more reliable to just disable it
+    ./mongodb-riscv.patch
+
+    # riscv64 platform config headers not included in the mongodb source
+    # as it's not an officially supported platform
+    # Considering this config can only be generated on a riscv64 machine,
+    # it's better to pre-generate it to allow cross-compilation
+    # (Likely you won't have a riscv64 board that has enough memory to build it)
+    # The patchfile is >1MB sized, ~150KB gzipped, so I didn't inline this patch in nixpkgs
+    (
+      fetchFromGitHub {
+        owner = "undefined-moe";
+        repo = "mozjs-riscv";
+        rev = "b0c78dbd9c817b8a042bb19f0fec5f069d89e7d5";
+        sha256 = "sha256-rwFFDPq6XTlJO4pMJ0PpEB31OVVsRlvQ+UADv7p7/A8=";
+      }
+      + "/mozjs-riscv.patch"
+    )
+  ];
 
   passthru.tests = {
     inherit (nixosTests) mongodb;
diff --git a/pkgs/servers/nosql/mongodb/mongodb-riscv.patch b/pkgs/servers/nosql/mongodb/mongodb-riscv.patch
new file mode 100644
index 000000000000..3738b9747ce4
--- /dev/null
+++ b/pkgs/servers/nosql/mongodb/mongodb-riscv.patch
@@ -0,0 +1,13 @@
+diff --git a/src/mongo/platform/pause.h b/src/mongo/platform/pause.h
+index 67fe3d94..b3f50efb 100644
+--- a/src/mongo/platform/pause.h
++++ b/src/mongo/platform/pause.h
+@@ -69,7 +69,7 @@
+ 
+ #define MONGO_YIELD_CORE_FOR_SMT() __asm__ volatile("rd %%ccr, %%g0" ::: "memory")
+ 
+-#elif defined(__EMSCRIPTEN__)
++#elif defined(__EMSCRIPTEN__) || defined(__riscv)
+ 
+ // TODO: What should this be?
+ #define MONGO_YIELD_CORE_FOR_SMT()
diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index b847dfc278df..cb7b91554e53 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -96,13 +96,13 @@ stdenv.mkDerivation rec {
     pcre-cpp
     sasl
     snappy
+    xz
     zlib
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cctools
   ]
-  ++ lib.optional stdenv.hostPlatform.isLinux net-snmp
-  ++ [ xz ];
+  ++ lib.optional stdenv.hostPlatform.isLinux net-snmp;
 
   # MongoDB keeps track of its build parameters, which tricks nix into
   # keeping dependencies to build inputs in the final output.
