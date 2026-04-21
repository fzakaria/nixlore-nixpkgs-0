From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Tue, 21 Apr 2026 12:20:58 +0000
Message-ID: <489526.c4288471949@nixpkgs.nixlore.dev>
In-Reply-To: <489526@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#issuecomment-4288471949
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra attempted to build the package, and unfortunately partially failed.
- ✔️ [x86_64-darwin](https://hydra.nixos.org/build/326734887) succeeded
- ⌛️ [aarch64-darwin](https://hydra.nixos.org/build/326734883) and [aarch64-linux](https://hydra.nixos.org/build/326734884) somehow timed out on rusty-v8? The build log looks good... Edit: both builds are successfully on cache.nixos.org ✔️
- ❌ [x86_64-linux](https://hydra.nixos.org/build/326734886) failed a checkphase test on deno. A new local build on master succeeded again. Edit: A rebuild on hydra was triggered.
```
thread 'uv_compat::tests::tty_reset_mode_restores_termios' (55495) panicked at libs/core/uv_compat/tests.rs:2485:7:
assertion `left == right` failed: ECHO flag should be restored after reset_mode
  left: 0
 right: 8
```

They all might be temporary issues...
