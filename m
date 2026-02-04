From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.221.5 -> 0.222.2
Date: Wed, 04 Feb 2026 20:52:18 +0000
Message-ID: <487011.c3849687305@nixpkgs.nixlore.dev>
In-Reply-To: <487011@nixpkgs.nixlore.dev>
References: <487011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487011#issuecomment-3849687305
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487011`
Commit: `00c6f9c80c1982d4c5c7d2369471f358b9951222`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- zed-editor
- zed-editor-fhs
- zed-editor.remote_server

---

Error logs: `x86_64-linux`

zed-editor
<pre>     |
note: `RemoteConnectionOptions` defined here
    --&gt; /build/source/crates/remote/src/remote_client.rs:1254:1
     |
1254 | pub enum RemoteConnectionOptions {
     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
...
1259 |     Mock(crate::transport::mock::MockConnectionOptions),
     |     ---- not covered
     = note: the matched value is of type `RemoteConnectionOptions`
help: ensure that all possible cases are being handled by adding a match arm with a wildcard pattern or an explicit pattern as shown
     |
 453 ~             },
 454 +             RemoteConnectionOptions::Mock(_) =&gt; todo!()
     |

For more information about this error, try `rustc --explain E0004`.
error: could not compile `title_bar` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: command `/nix/store/yqcsaywfvcyy9wmbzb5fawp29icgi7cb-cargo-1.92.0/bin/cargo test --no-run --message-format json-render-diagnostics --profile release --target x86_64-unknown-linux-gnu --offline` exited with code 101</pre>
