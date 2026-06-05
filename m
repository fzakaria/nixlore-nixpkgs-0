From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: update to b9503 and use nodejs_latest
Date: Fri, 05 Jun 2026 01:57:59 +0000
Message-ID: <527923.c4627467192@nixpkgs.nixlore.dev>
In-Reply-To: <527923@nixpkgs.nixlore.dev>
References: <527923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527923#issuecomment-4627467192
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 527923` on x86_64-linux NixOS 26.05:

```
:white_check_mark: 4 packages built:
  - llama-cpp
  - llama-cpp-rocm
  - llama-cpp-vulkan
  - ramalama
```

`tabby` fails but the failure is unrelated to this PR — it's the known `metrics-0.22.3` Rust lifetime issue (`E0521`, see [rust-lang/rust#141402](https://github.com/rust-lang/rust/issues/141402)) which also fails on master.

Smoke-tested the built `llama-cpp-vulkan` binary on an NVIDIA RTX 5060 Ti — `llama-cli --list-devices` cleanly enumerates `Vulkan0: NVIDIA GeForce RTX 5060 Ti (16557 MiB, 14539 MiB free)`. Build artifacts ship `libggml-vulkan.so` as expected.
