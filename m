From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 8983 -> 9080
Date: Sat, 02 May 2026 10:49:48 +0000
Message-ID: <515820.c4363625884@nixpkgs.nixlore.dev>
In-Reply-To: <515820@nixpkgs.nixlore.dev>
References: <515820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515820#issuecomment-4363625884
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515820`
Commit: `11c03c562f708a0e199f7dd2989245a87867fa19`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tabby

  :white_check_mark: 8 packages built:

- llama-cpp
- llama-cpp-rocm
- llama-cpp-rocm.dev
- llama-cpp-vulkan
- llama-cpp-vulkan.dev
- llama-cpp.dev
- ramalama
- ramalama.dist

---

Error logs: `x86_64-linux`

tabby
<pre>...
77 | /         LOCAL_RECORDER.with(|local_recorder| {
78 | |             local_recorder.set(Some(recorder_ptr));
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
warning: build failed, waiting for other jobs to finish...</pre>
