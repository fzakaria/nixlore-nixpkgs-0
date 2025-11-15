From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: replace `git` with `gitMinimal`
Date: Sat, 15 Nov 2025 20:38:26 +0000
Message-ID: <461965.c3536866755@nixpkgs.nixlore.dev>
In-Reply-To: <461965@nixpkgs.nixlore.dev>
References: <461965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461965#issuecomment-3536866755
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely *better* because the build scope is smaller. But I wonder why we need it in the first place.

---

I did a build without `git` at all and with `gitMinimal`. Here's the diff:

```diff
diff -urN /nix/store/rkyy44h47p7wa8qkm0l6j26z6682hwmz-llama-cpp-6981/lib/cmake/ggml/ggml-config.cmake /nix/store/lwbwf53m7v9mlax3s0cg3aqapk98r40v-llama-cpp-6981/lib/cmake/ggml/ggml-config.cmake
--- /nix/store/rkyy44h47p7wa8qkm0l6j26z6682hwmz-llama-cpp-6981/lib/cmake/ggml/ggml-config.cmake	1969-12-31 19:00:01
+++ /nix/store/lwbwf53m7v9mlax3s0cg3aqapk98r40v-llama-cpp-6981/lib/cmake/ggml/ggml-config.cmake	1969-12-31 19:00:01
@@ -49,7 +49,7 @@
 set(GGML_BLAS_VENDOR "Apple")
 set(GGML_BLAS_VENDOR_DEFAULT "Apple")
 set(GGML_BMI2 "OFF")
-set(GGML_BUILD_COMMIT "647b960")
+set(GGML_BUILD_COMMIT "unknown")
 set(GGML_BUILD_EXAMPLES "OFF")
 set(GGML_BUILD_NUMBER "6981")
 set(GGML_BUILD_TESTS "OFF")
@@ -78,6 +78,7 @@
 set(GGML_F16C "OFF")
 set(GGML_FATAL_WARNINGS "OFF")
 set(GGML_FMA "OFF")
+set(GGML_GIT_DIRTY "128")
 set(GGML_GPROF "OFF")
 set(GGML_HEXAGON "OFF")
 set(GGML_HIP "FALSE")
@@ -131,7 +132,7 @@
 set(GGML_SYCL_F16 "OFF")
 set(GGML_SYCL_GRAPH "ON")
 set(GGML_SYCL_TARGET "INTEL")
-set(GGML_VERSION "0.9.4")
+set(GGML_VERSION "0.9.4-dirty")
 set(GGML_VERSION_BASE "0.9.4")
 set(GGML_VERSION_MAJOR "0")
 set(GGML_VERSION_MINOR "9")
diff -urN /nix/store/rkyy44h47p7wa8qkm0l6j26z6682hwmz-llama-cpp-6981/lib/cmake/ggml/ggml-version.cmake /nix/store/lwbwf53m7v9mlax3s0cg3aqapk98r40v-llama-cpp-6981/lib/cmake/ggml/ggml-version.cmake
--- /nix/store/rkyy44h47p7wa8qkm0l6j26z6682hwmz-llama-cpp-6981/lib/cmake/ggml/ggml-version.cmake	1969-12-31 19:00:01
+++ /nix/store/lwbwf53m7v9mlax3s0cg3aqapk98r40v-llama-cpp-6981/lib/cmake/ggml/ggml-version.cmake	1969-12-31 19:00:01
@@ -9,19 +9,19 @@
 # The variable CVF_VERSION must be set before calling configure_file().


-set(PACKAGE_VERSION "0.9.4")
+set(PACKAGE_VERSION "0.9.4-dirty")

 if(PACKAGE_VERSION VERSION_LESS PACKAGE_FIND_VERSION)
   set(PACKAGE_VERSION_COMPATIBLE FALSE)
 else()

-  if("0.9.4" MATCHES "^([0-9]+)\\.")
+  if("0.9.4-dirty" MATCHES "^([0-9]+)\\.")
     set(CVF_VERSION_MAJOR "${CMAKE_MATCH_1}")
     if(NOT CVF_VERSION_MAJOR VERSION_EQUAL 0)
       string(REGEX REPLACE "^0+" "" CVF_VERSION_MAJOR "${CVF_VERSION_MAJOR}")
     endif()
   else()
-    set(CVF_VERSION_MAJOR "0.9.4")
+    set(CVF_VERSION_MAJOR "0.9.4-dirty")
   endif()

   if(PACKAGE_FIND_VERSION_RANGE)
diff -urN /nix/store/rkyy44h47p7wa8qkm0l6j26z6682hwmz-llama-cpp-6981/lib/pkgconfig/llama.pc /nix/store/lwbwf53m7v9mlax3s0cg3aqapk98r40v-llama-cpp-6981/lib/pkgconfig/llama.pc
--- /nix/store/rkyy44h47p7wa8qkm0l6j26z6682hwmz-llama-cpp-6981/lib/pkgconfig/llama.pc	1969-12-31 19:00:01
+++ /nix/store/lwbwf53m7v9mlax3s0cg3aqapk98r40v-llama-cpp-6981/lib/pkgconfig/llama.pc	1969-12-31 19:00:01
@@ -1,7 +1,7 @@
-prefix=/nix/store/rkyy44h47p7wa8qkm0l6j26z6682hwmz-llama-cpp-6981
-exec_prefix=/nix/store/rkyy44h47p7wa8qkm0l6j26z6682hwmz-llama-cpp-6981
-libdir=/nix/store/rkyy44h47p7wa8qkm0l6j26z6682hwmz-llama-cpp-6981/lib
-includedir=/nix/store/rkyy44h47p7wa8qkm0l6j26z6682hwmz-llama-cpp-6981/include
+prefix=/nix/store/lwbwf53m7v9mlax3s0cg3aqapk98r40v-llama-cpp-6981
+exec_prefix=/nix/store/lwbwf53m7v9mlax3s0cg3aqapk98r40v-llama-cpp-6981
+libdir=/nix/store/lwbwf53m7v9mlax3s0cg3aqapk98r40v-llama-cpp-6981/lib
+includedir=/nix/store/lwbwf53m7v9mlax3s0cg3aqapk98r40v-llama-cpp-6981/include

 Name: llama
 Description: Port of Facebook's LLaMA model in C/C++
```

(This is the totality of the diff, excluding binaries.)

---

I think `git` is used in `llama-cpp` (and `llama-cpp-python`) build environments when running from a git checkout (with complete `.git` directory) to determine the sequence version number from the history. We are not including `.git` in our build trees, so it cannot calculate the intended version number, even if it tries.

This is probably the reason why in the version *with* `git` present in the scope we see `unknown` and `dirty` and `set(GGML_GIT_DIRTY "128")` - it attempts to run `git` commands but fails.

So unless we run from a complete git checkout with full history ([which is at the moment not reproducible](https://github.com/NixOS/nixpkgs/issues/8567) due repack behavior), I don't think we should have `git` at all.

---

You may also wonder how `llama.cpp` gets any versions encoded in its `cmake` files if it has no `.git` during the build run. This is achieved during the `src` derivation preparation and later passed to `cmake`:

```
  src = fetchFromGitHub {
    owner = "ggml-org";
    repo = "llama.cpp";
    tag = "b${finalAttrs.version}";
    hash = "sha256-0WtiHDlMeb+m2XcMwkPFY1mtwVTwRJUoxQSwzpiRbts=";
    leaveDotGit = true;
    postFetch = ''
      git -C "$out" rev-parse --short HEAD > $out/COMMIT
      find "$out" -name .git -print0 | xargs -0 rm -rf
    '';
  };

  preConfigure = ''
    prependToVar cmakeFlags "-DLLAMA_BUILD_COMMIT:STRING=$(cat COMMIT)"
  '';

```

---

So I'd rather rip off `git` completely, unless we have an argument to keep it.

Thoughts? @philiptaron FYI
