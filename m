From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: enable __structuredAttrs and strictDeps
Date: Sun, 23 Aug 2026 22:09:35 +0000
Message-ID: <555851.c5388737761@nixpkgs.nixlore.dev>
In-Reply-To: <555851@nixpkgs.nixlore.dev>
References: <555851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555851#issuecomment-5388737761
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555851`
Commit: `0b0c79f7c33398d71a2291946a3b94556d8b5a6b`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- llama-cpp-vulkan
- ramalama
- tabby

  :white_check_mark: 2 packages built:

- llama-cpp
- llama-cpp-rocm

---

llama-cpp-vulkan
<pre>-- Adding CPU backend variant ggml-cpu-cascadelake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vnni GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VNNI
-- x86 detected
-- Adding CPU backend variant ggml-cpu-icelake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vbmi;-mavx512vnni GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VBMI;GGML_AVX512_VNNI
-- x86 detected
-- Adding CPU backend variant ggml-cpu-cooperlake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vnni;-mavx512bf16 GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VNNI;GGML_AVX512_BF16
-- x86 detected
-- Adding CPU backend variant ggml-cpu-zen4: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vbmi;-mavx512vnni;-mavx512bf16 GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VBMI;GGML_AVX512_VNNI;GGML_AVX512_BF16
-- x86 detected
-- Adding CPU backend variant ggml-cpu-alderlake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavxvnni GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX_VNNI
-- x86 detected
-- Adding CPU backend variant ggml-cpu-sapphirerapids: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vbmi;-mavx512vnni;-mavx512bf16;-mamx-tile;-mamx-int8 GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VBMI;GGML_AVX512_VNNI;GGML_AVX512_BF16;GGML_AMX_TILE;GGML_AMX_INT8
CMake Error at /nix/store/s35s3anz14hil6dk30m9ahax5447ap9r-cmake-4.3.4/share/cmake-4.3/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find Vulkan (missing: glslc) (found version &quot;1.4.357&quot;)
Call Stack (most recent call first):
  /nix/store/s35s3anz14hil6dk30m9ahax5447ap9r-cmake-4.3.4/share/cmake-4.3/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/s35s3anz14hil6dk30m9ahax5447ap9r-cmake-4.3.4/share/cmake-4.3/Modules/FindVulkan.cmake:710 (find_package_handle_standard_args)
  ggml/src/ggml-vulkan/CMakeLists.txt:9 (find_package)

-- Configuring incomplete, errors occurred!</pre>

tabby
<pre>78 | |             local_recorder.set(Some(recorder_ptr));
79 | |         });
   | |          ^
   | |          |
   | |__________`recorder` escapes the associated function body here
   |            argument requires that `&#x27;1` must outlive `&#x27;static`
   |
note: raw pointer casts of trait objects cannot extend lifetimes
  --&gt; /build/tabby-0.28.0-vendor/source-registry-0/metrics-0.22.3/src/recorder/mod.rs:75:60
   |
75 |         let recorder_ptr = unsafe { NonNull::new_unchecked(recorder as *const _ as *mut _) };
   |                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   = note: this was previously accepted by the compiler but was changed recently
   = help: see &lt;https://github.com/rust-lang/rust/issues/141402&gt; for more information

For more information about this error, try `rustc --explain E0521`.
error: could not compile `metrics` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
warning: `tabby-common` (lib) generated 1 warning (run `cargo fix --lib -p tabby-common` to apply 1 suggestion)
warning: `tabby-inference` (lib) generated 2 warnings (run `cargo fix --lib -p tabby-inference` to apply 2 suggestions)</pre>
