From: "Zirconium419122" <Zirconium419122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 8548 -> 8664
Date: Sat, 04 Apr 2026 17:28:36 +0000
Message-ID: <506681.c4187451845@nixpkgs.nixlore.dev>
In-Reply-To: <506681@nixpkgs.nixlore.dev>
References: <506681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506681#issuecomment-4187451845
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506681`
Commit: `e4c5eece64536873adf69610e9aa346e6d5adbfd`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- haskellPackages.llama-cpp-hs
- haskellPackages.llama-cpp-hs.doc
- local-ai

  :x: 1 package failed to build:

- tabby

  :white_check_mark: 9 packages built:

- llama-cpp
- llama-cpp-rocm
- llama-cpp-rocm.dev
- llama-cpp-vulkan
- llama-cpp-vulkan.dev
- llama-cpp.dev
- nixpkgs-manual
- ramalama
- ramalama.dist

---

Error logs: `x86_64-linux`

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
