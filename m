From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal_capi: 0.2.5 -> 0.2.6
Date: Thu, 13 Aug 2026 23:30:17 +0000
Message-ID: <552383.c5287565240@nixpkgs.nixlore.dev>
In-Reply-To: <552383@nixpkgs.nixlore.dev>
References: <552383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552383#issuecomment-5287565240
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552383`
Commit: `7736d22f64613694319126827130387d5413d704`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tabby

  :white_check_mark: 27 packages built:

- aporetic
- chiri
- feishin
- feishin-web
- grok-cli
- iosevka
- iosevka-comfy.comfy
- iosevka-comfy.comfy-duo
- iosevka-comfy.comfy-fixed
- iosevka-comfy.comfy-motion
- iosevka-comfy.comfy-motion-duo
- iosevka-comfy.comfy-motion-fixed
- iosevka-comfy.comfy-wide
- iosevka-comfy.comfy-wide-duo
- iosevka-comfy.comfy-wide-fixed
- iosevka-comfy.comfy-wide-motion
- iosevka-comfy.comfy-wide-motion-duo
- iosevka-comfy.comfy-wide-motion-fixed
- llama-cpp
- llama-cpp-vulkan
- nodejs-slim_26 (nodejs-slim_latest)
- nodejs_26 (nodejs_latest)
- papra
- podman-desktop
- ramalama
- temporal_capi
- vue-language-server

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
  --&gt; /nix/var/nix/builds/nix-6269-2171923308/tabby-0.28.0-vendor/source-registry-0/metrics-0.22.3/src/recorder/mod.rs:75:60
   |
75 |         let recorder_ptr = unsafe { NonNull::new_unchecked(recorder as *const _ as *mut _) };
   |                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   = note: this was previously accepted by the compiler but was changed recently
   = help: see &lt;https://github.com/rust-lang/rust/issues/141402&gt; for more information

For more information about this error, try `rustc --explain E0521`.
error: could not compile `metrics` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
