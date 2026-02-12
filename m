From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.221.5 -> 0.223.3
Date: Thu, 12 Feb 2026 08:46:27 +0000
Message-ID: <489714.c3889532527@nixpkgs.nixlore.dev>
In-Reply-To: <489714@nixpkgs.nixlore.dev>
References: <489714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489714#issuecomment-3889532527
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After building I found out that another place is broken now, so we might have to wait a bit longer:

```rust
   Compiling rules_library v0.1.0 (/build/source/crates/rules_library)
   Compiling recent_projects v0.1.0 (/build/source/crates/recent_projects)
error[E0004]: non-exhaustive patterns: `RemoteConnectionOptions::Mock(_)` not covered
    --> crates/recent_projects/src/remote_connections.rs:239:35
     |
 239 | ...                   match connection_options {
     |                             ^^^^^^^^^^^^^^^^^^ pattern `RemoteConnectionOptions::Mock(_)` not covered
     |
note: `RemoteConnectionOptions` defined here
    --> /build/source/crates/remote/src/remote_client.rs:1254:1
     |
1254 | pub enum RemoteConnectionOptions {
     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
...
1259 |     Mock(crate::transport::mock::MockConnectionOptions),
     |     ---- not covered
     = note: the matched value is of type `RemoteConnectionOptions`
help: ensure that all possible cases are being handled by adding a match arm with a wildcard pattern or an explicit pattern as shown
     |
 244 ~                                 },
 245 +                                 RemoteConnectionOptions::Mock(_) => todo!()
     |

error[E0004]: non-exhaustive patterns: `RemoteConnectionOptions::Mock(_)` not covered
    --> crates/recent_projects/src/remote_connections.rs:302:35
     |
 302 | ...                   match connection_options {
     |                             ^^^^^^^^^^^^^^^^^^ pattern `RemoteConnectionOptions::Mock(_)` not covered
     |
note: `RemoteConnectionOptions` defined here
    --> /build/source/crates/remote/src/remote_client.rs:1254:1
     |
1254 | pub enum RemoteConnectionOptions {
     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
...
1259 |     Mock(crate::transport::mock::MockConnectionOptions),
     |     ---- not covered
     = note: the matched value is of type `RemoteConnectionOptions`
help: ensure that all possible cases are being handled by adding a match arm with a wildcard pattern or an explicit pattern as shown
     |
 307 ~                                 },
 308 +                                 RemoteConnectionOptions::Mock(_) => todo!()
     |

error[E0004]: non-exhaustive patterns: `&RemoteConnectionOptions::Mock(_)` not covered
    --> crates/recent_projects/src/remote_servers.rs:390:26
     |
 390 |         let data = match &connection {
     |                          ^^^^^^^^^^^ pattern `&RemoteConnectionOptions::Mock(_)` not covered
     |
note: `RemoteConnectionOptions` defined here
    --> /build/source/crates/remote/src/remote_client.rs:1254:1
     |
1254 | pub enum RemoteConnectionOptions {
     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
...
1259 |     Mock(crate::transport::mock::MockConnectionOptions),
     |     ---- not covered
     = note: the matched value is of type `&RemoteConnectionOptions`
help: ensure that all possible cases are being handled by adding a match arm with a wildcard pattern or an explicit pattern as shown
     |
 402 ~             },
 403 ~             &RemoteConnectionOptions::Mock(_) => todo!(),
     |

error[E0004]: non-exhaustive patterns: `&RemoteConnectionOptions::Mock(_)` not covered
    --> crates/recent_projects/src/recent_projects.rs:753:53
     |
 753 | ...                   Icon::new(match options {
     |                                       ^^^^^^^ pattern `&RemoteConnectionOptions::Mock(_)` not covered
     |
note: `RemoteConnectionOptions` defined here
    --> /build/source/crates/remote/src/remote_client.rs:1254:1
     |
1254 | pub enum RemoteConnectionOptions {
     | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
...
1259 |     Mock(crate::transport::mock::MockConnectionOptions),
     |     ---- not covered
     = note: the matched value is of type `&RemoteConnectionOptions`
help: ensure that all possible cases are being handled by adding a match arm with a wildcard pattern or an explicit pattern as shown
     |
 756 ~                                         RemoteConnectionOptions::Docker(_) => IconName::Box,
 757 ~                                         &RemoteConnectionOptions::Mock(_) => todo!(),
     |

For more information about this error, try `rustc --explain E0004`.
```

This commit fixes the issue: https://github.com/zed-industries/zed/commit/ee3f40fe25d206ca363b753e5b86e09ac6181eca


Note: I closed the old PR and opened this one because I could not change the title of the PR due to changing my username
