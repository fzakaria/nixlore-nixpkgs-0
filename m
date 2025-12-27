From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] unftp: 0.15.1 -> 0.15.2
Date: Sat, 27 Dec 2025 21:54:10 +0000
Message-ID: <474631.c3694248686@nixpkgs.nixlore.dev>
In-Reply-To: <474631@nixpkgs.nixlore.dev>
References: <474631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474631#issuecomment-3694248686
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474631`
Commit: `f1dd13e7c40c5c98de92be9d440415f42387bc2b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- unftp

---

Error logs: `x86_64-linux`

unftp
<pre>   --> /build/unftp-0.15.2-vendor/libunftp-0.21.1/src/server/controlchan/control_loop.rs:227:28
    |
227 |                         && let Err(err) = tx.send(ProxyLoopMsg::CloseDataPortCommand(shared_session.clone())).await
    |                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> /build/unftp-0.15.2-vendor/libunftp-0.21.1/src/server/proxy_protocol.rs:284:28
    |
284 |                         if let Some(active_datachan_hash) = &session.proxy_active_datachan
    |                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

   Compiling opendal v0.53.3
   Compiling slog-google v0.1.0 (/build/source/crates/googlelog)
For more information about this error, try `rustc --explain E0658`.
error: could not compile `libunftp` (lib) due to 3 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
