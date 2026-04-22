From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.0
Date: Wed, 22 Apr 2026 11:09:57 +0000
Message-ID: <512341.c4295679846@nixpkgs.nixlore.dev>
In-Reply-To: <512341@nixpkgs.nixlore.dev>
References: <512341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512341#issuecomment-4295679846
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on 


```
   Compiling migration v0.16.0 (/build/source/crates/migration)
error[E0433]: failed to resolve: use of undeclared type `Duration`
   --> crates/services/src/task_manager/scheduler.rs:119:38
    |
119 |                     Instant::now() + Duration::from_secs(next_train),
    |                                      ^^^^^^^^ use of undeclared type `Duration`
    |
help: consider importing one of these items
    |
  9 + use std::time::Duration;
    |
  9 + use chrono::Duration;
    |
  9 + use registry::types::duration::Duration;
    |
  9 + use tokio::time::Duration;
    |

error[E0433]: failed to resolve: use of undeclared type `Duration`
   --> crates/services/src/task_manager/scheduler.rs:283:46
    |
283 | ...                   Instant::now() + Duration::from_secs(5 * 60),
    |                                        ^^^^^^^^ use of undeclared type `Duration`
    |
help: consider importing one of these items
    |
  9 + use std::time::Duration;
    |
  9 + use chrono::Duration;
    |
  9 + use registry::types::duration::Duration;
    |
  9 + use tokio::time::Duration;
    |

error[E0433]: failed to resolve: use of undeclared type `Duration`
   --> crates/services/src/task_manager/scheduler.rs:288:67
    |
288 | ...                   next_metric_update = Instant::now() + Duration::from_secs(86400);
    |                                                             ^^^^^^^^ use of undeclared type `Duration`
    |
help: consider importing one of these items
    |
  9 + use std::time::Duration;
    |
  9 + use chrono::Duration;
    |
  9 + use registry::types::duration::Duration;
    |
  9 + use tokio::time::Duration;
    |

error[E0433]: failed to resolve: use of undeclared type `Duration`
   --> crates/services/src/task_manager/scheduler.rs:380:50
    |
380 | ...                   Instant::now() + Duration::from_secs(train_frequency),
    |                                        ^^^^^^^^ use of undeclared type `Duration`
    |
help: consider importing one of these items
    |
  9 + use std::time::Duration;
    |
  9 + use chrono::Duration;
    |
  9 + use registry::types::duration::Duration;
    |
  9 + use tokio::time::Duration;
    |

error[E0425]: cannot find type `Duration` in this scope
   --> crates/services/src/task_manager/scheduler.rs:537:35
    |
537 |     pub fn wake_up_time(&self) -> Duration {
    |                                   ^^^^^^^^ not found in this scope
    |
help: consider importing one of these items
    |
  9 + use std::time::Duration;
    |
  9 + use chrono::Duration;
    |
  9 + use registry::types::duration::Duration;
    |
  9 + use tokio::time::Duration;
    |

warning: unused imports: `ObjectType` and `Property`
  --> crates/services/src/task_manager/index.rs:14:19
   |
14 |         prelude::{ObjectType, Property},
   |                   ^^^^^^^^^^  ^^^^^^^^
   |
   = note: `#[warn(unused_imports)]` (part of `#[warn(unused)]`) on by default

warning: unused import: `blob_hash::BlobHash`
  --> crates/services/src/task_manager/index.rs:32:5
   |
32 |     blob_hash::BlobHash,
   |     ^^^^^^^^^^^^^^^^^^^

Some errors have detailed explanations: E0425, E0433.
For more information about an error, try `rustc --explain E0425`.
warning: `services` (lib) generated 2 warnings
error: could not compile `services` (lib) due to 5 previous errors; 2 warnings emitted
warning: build failed, waiting for other jobs to finish...
warning: `common` (lib) generated 17 warnings (run `cargo fix --lib -p common` to apply 16 suggestions)
```
