From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.115.1 -> 0.116.0
Date: Sun, 27 Sep 2026 15:01:17 +0000
Message-ID: <567469.c5856992208@nixpkgs.nixlore.dev>
In-Reply-To: <567469@nixpkgs.nixlore.dev>
References: <567469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567469#issuecomment-5856992208
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567469`
Commit: `0bbb6ca452ec990f6ea57618443e78d80245ff34`

---
### `aarch64-darwin`

  ⏩ 1 package blacklisted:

- tests.writers.simple.nu

  ❌ 2 packages failed to build:

- nushellPlugins.formats
- nushellPlugins.polars

  ✅ 10 packages built:

- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.batdiff
- nushell
- nushellPlugins.gstat
- nushellPlugins.query
- bat-extras.prettybat

---

nushellPlugins.formats
<pre>    |
note: `ServerCommunicationIo` defined here
   --&gt; crates/nu-plugin-core/src/communication_mode/mod.rs:407:1
    |
407 | pub enum ServerCommunicationIo {
    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
...
410 |     LocalSocket {
    |     ----------- not covered
    = note: the matched value is of type `ServerCommunicationIo`
help: ensure that all possible cases are being handled by adding a match arm with a wildcard pattern or an explicit pattern as shown
    |
124 ~         ),
125 ~         ServerCommunicationIo::LocalSocket { .. } =&gt; todo!(),
    |

   Compiling const_format v0.2.35
For more information about this error, try `rustc --explain E0004`.
error: could not compile `nu-plugin-engine` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

nushellPlugins.polars
<pre>    |           ^^^^^^^^^^^^^^^^^^^^^^^^^ pattern `ServerCommunicationIo::LocalSocket { .. }` not covered
    |
note: `ServerCommunicationIo` defined here
   --&gt; crates/nu-plugin-core/src/communication_mode/mod.rs:407:1
    |
407 | pub enum ServerCommunicationIo {
    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
...
410 |     LocalSocket {
    |     ----------- not covered
    = note: the matched value is of type `ServerCommunicationIo`
help: ensure that all possible cases are being handled by adding a match arm with a wildcard pattern or an explicit pattern as shown
    |
124 ~         ),
125 ~         ServerCommunicationIo::LocalSocket { .. } =&gt; todo!(),
    |

For more information about this error, try `rustc --explain E0004`.
error: could not compile `nu-plugin-engine` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
