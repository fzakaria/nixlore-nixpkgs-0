From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] deno: fix errors building v8 crate with Clang 23
Date: Wed, 02 Dec 2026 04:27:15 +0000
Message-ID: <596420.patch.0e6709843a83@nixpkgs.nixlore.dev>
In-Reply-To: <596420@nixpkgs.nixlore.dev>
References: <596420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596420/commits/0e6709843a8358e427504a0da594b2df090460e5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following errors:

    error[E0425]: cannot find value `v8_String_WriteFlags_kNullTerminate` in module `crate::binding`
    error[E0425]: cannot find value `v8_String_WriteFlags_kReplaceInvalidUtf8` in module `crate::binding`
---
 pkgs/by-name/de/deno/rusty-v8/default.nix  |  1 +
 pkgs/by-name/de/deno/rusty-v8/llvm23.patch | 33 ++++++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/de/deno/rusty-v8/llvm23.patch

diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
index 3395a19665b6..5459ec2b1a24 100644
--- a/pkgs/by-name/de/deno/rusty-v8/default.nix
+++ b/pkgs/by-name/de/deno/rusty-v8/default.nix
@@ -84,6 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   patches = [
     ./librusty_v8_no_downloads.patch
     ./llvm22.patch
+    ./llvm23.patch
     ./gn_inputs_fix.patch
     ./c_additional_outputs.patch
   ]
diff --git a/pkgs/by-name/de/deno/rusty-v8/llvm23.patch b/pkgs/by-name/de/deno/rusty-v8/llvm23.patch
new file mode 100644
index 000000000000..57fe0760cfdf
--- /dev/null
+++ b/pkgs/by-name/de/deno/rusty-v8/llvm23.patch
@@ -0,0 +1,33 @@
+diff --git a/build.rs b/build.rs
+index d570790bbd..91f3c3d805 100644
+--- a/build.rs
++++ b/build.rs
+@@ -259,6 +259,7 @@ fn build_binding() {
+     .rustified_enum(".*Intercepted")
+     .bitfield_enum(".*GCType")
+     .bitfield_enum(".*GCCallbackFlags")
++    .allowlist_item("v8_.*")
+     .allowlist_item("v8__.*")
+     .allowlist_item("cppgc__.*")
+     .allowlist_item("RustObj")
+diff --git a/src/binding.hpp b/src/binding.hpp
+index ff3ded95bb..023ba733a5 100644
+--- a/src/binding.hpp
++++ b/src/binding.hpp
+@@ -24,6 +24,16 @@
+ 
+ static int v8__String__kMaxLength = v8::String::kMaxLength;
+ 
++#if defined(__clang__) && __clang_major__ >= 23
++// These aren’t found when building with Clang 23. This is fixed upstream, but
++// it involves updating to a new v8 version, which is too big to cherry-pick.
++static int v8_String_WriteFlags_kNullTerminate =
++    v8::String::WriteFlags::kNullTerminate;
++
++static int v8_String_WriteFlags_kReplaceInvalidUtf8 =
++    v8::String::WriteFlags::kReplaceInvalidUtf8;
++#endif
++
+ static size_t v8__TypedArray__kMaxByteLength = v8::TypedArray::kMaxByteLength;
+ 
+ static size_t v8__TYPED_ARRAY_MAX_SIZE_IN_HEAP =
