From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] warpgate: 0.30.6 -> 0.32.0
Date: Thu, 10 Dec 2026 04:37:26 +0000
Message-ID: <600143.c7575195089@nixpkgs.nixlore.dev>
In-Reply-To: <600143@nixpkgs.nixlore.dev>
References: <600143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600143#issuecomment-7575195089
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600143 --additional-package nixosTests.warpgate`
Commit: `9a79e0f307ea0c984480e10315b144d6f6d62e8a`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- warpgate
- nixosTests.warpgate

---

warpgate
<pre>31 |     warnings.extend(RUNTIME_WARNINGS.lock().map_or_default(|w| w.clone()));
   |                                             ^^^^^^^^^^^^^^
   |
   = note: see issue #138099 &lt;https://github.com/rust-lang/rust/issues/138099&gt; for more information
   = help: add `#![feature(result_option_map_or_default)]` to the crate attributes to enable
   = note: this compiler was built on 2026-04-14; consider upgrading it if it is out of date

error[E0658]: use of unstable library feature `result_option_map_or_default`
  --&gt; warpgate-common/src/helpers/websocket.rs:70:30
   |
70 |                 reason: data.map_or_default(|data| data.reason.to_string()),
   |                              ^^^^^^^^^^^^^^
   |
   = note: see issue #138099 &lt;https://github.com/rust-lang/rust/issues/138099&gt; for more information
   = help: add `#![feature(result_option_map_or_default)]` to the crate attributes to enable
   = note: this compiler was built on 2026-04-14; consider upgrading it if it is out of date

For more information about this error, try `rustc --explain E0658`.
error: could not compile `warpgate-common` (lib) due to 3 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
