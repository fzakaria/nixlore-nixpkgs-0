From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 10408 -> 0.2.0
Date: Sun, 23 Aug 2026 19:20:12 +0000
Message-ID: <555817.c5387986055@nixpkgs.nixlore.dev>
In-Reply-To: <555817@nixpkgs.nixlore.dev>
References: <555817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555817#issuecomment-5387986055
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555817`
Commit: `11c7d60e169ba1c5f4947a2c7c41f70dc932271e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tabby

  :white_check_mark: 4 packages built:

- llama-cpp
- llama-cpp-rocm
- llama-cpp-vulkan
- ramalama

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tabby

  :white_check_mark: 3 packages built:

- llama-cpp
- llama-cpp-vulkan
- ramalama

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tabby

  :white_check_mark: 3 packages built:

- llama-cpp
- llama-cpp-vulkan
- ramalama

---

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

   Compiling rustls-native-certs v0.8.1
For more information about this error, try `rustc --explain E0521`.
   Compiling linked-hash-map v0.5.6
error: could not compile `metrics` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---

tabby
<pre>77 | /         LOCAL_RECORDER.with(|local_recorder| {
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
   Compiling pem v3.0.4
error: could not compile `metrics` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---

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
  --&gt; /nix/var/nix/builds/nix-20879-620736688/tabby-0.28.0-vendor/source-registry-0/metrics-0.22.3/src/recorder/mod.rs:75:60
   |
75 |         let recorder_ptr = unsafe { NonNull::new_unchecked(recorder as *const _ as *mut _) };
   |                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   = note: this was previously accepted by the compiler but was changed recently
   = help: see &lt;https://github.com/rust-lang/rust/issues/141402&gt; for more information

For more information about this error, try `rustc --explain E0521`.
error: could not compile `metrics` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
