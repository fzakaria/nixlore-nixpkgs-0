From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reel: init at 0.7.5
Date: Mon, 06 Oct 2025 21:11:19 +0000
Message-ID: <447956.c3374161804@nixpkgs.nixlore.dev>
In-Reply-To: <447956@nixpkgs.nixlore.dev>
References: <447956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447956#issuecomment-3374161804
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arsfeld build fails with
```
reel>    Compiling reel v0.7.0 (/build/source)
reel> error[E0412]: cannot find type `DateTime` in this scope
reel>   --> src/backends/traits.rs:87:23
reel>    |
reel> 87 |         scheduled_at: DateTime<Utc>,
reel>    |                       ^^^^^^^^ not found in this scope
reel>    |
reel>    = note: struct `crate::cache::metadata::tests::DateTime` exists but is inaccessible
reel> help: consider importing one of these items
reel>    |
reel> 68 +     use crate::db::migrations::sea_orm::prelude::DateTime;
reel>    |
reel> 68 +     use chrono::DateTime;
reel>    |
reel> 68 +     use gstreamer::DateTime;
reel>    |
reel> 68 +     use gstreamer::tags::DateTime;
reel>    |
reel>      and 3 other candidates
reel> 
reel> error[E0422]: cannot find struct, variant or union type `SearchResults` in this scope
reel>   --> src/backends/traits.rs:92:23
reel>    |
reel> 92 |         let results = SearchResults {
reel>    |                       ^^^^^^^^^^^^^ not found in this scope
reel>    |
reel> help: consider importing this variant
reel>    |
reel> 68 +     use crate::workers::search_worker::SearchWorkerOutput::SearchResults;
reel>    |
reel> 
reel> error[E0422]: cannot find struct, variant or union type `WatchStatus` in this scope
reel>    --> src/backends/traits.rs:105:22
reel>     |
reel> 105 |         let status = WatchStatus {
reel>     |                      ^^^^^^^^^^^ not found in this scope
reel> 
reel> error[E0422]: cannot find struct, variant or union type `WatchStatus` in this scope
reel>    --> src/backends/traits.rs:123:22
reel>     |
reel> 123 |         let status = WatchStatus {
reel>     |                      ^^^^^^^^^^^ not found in this scope
reel> 
reel> error[E0422]: cannot find struct, variant or union type `SyncResult` in this scope
reel>    --> src/backends/traits.rs:138:22
reel>     |
reel> 138 |         let result = SyncResult {
reel>     |                      ^^^^^^^^^^ not found in this scope
reel>     |
reel> help: consider importing this struct
reel>     |
reel> 68  +     use crate::services::core::sync::SyncResult;
reel>     |
reel> 
reel> error[E0433]: failed to resolve: use of undeclared type `BackendId`
reel>    --> src/backends/traits.rs:139:25
reel>     |
reel> 139 |             backend_id: BackendId::from("test_backend"),
reel>     |                         ^^^^^^^^^ use of undeclared type `BackendId`
reel>     |
reel> note: struct `crate::models::identifiers::BackendId` exists but is inaccessible
reel>    --> src/models/identifiers.rs:9:9
reel>     |
reel> 9   |         pub struct $name(String);
reel>     |         ^^^^^^^^^^^^^^^^^^^^^^^^^ not accessible
reel> ...
reel> 70  | impl_id_type!(BackendId);
reel>     | ------------------------ in this macro invocation
reel>     = note: this error originates in the macro `impl_id_type` (in Nightly builds, run with -Z macro-backtrace for more info)
reel> 
reel> error[E0433]: failed to resolve: use of undeclared type `BackendType`
reel>    --> src/backends/traits.rs:268:20
reel>     |
reel> 268 |         assert_eq!(BackendType::Plex.to_string(), "Plex");
reel>     |                    ^^^^^^^^^^^ use of undeclared type `BackendType`
reel>     |
reel> help: consider importing this enum
reel>     |
reel> 68  +     use crate::ui::dialogs::auth_dialog::BackendType;
reel>     |
reel> 
reel> error[E0433]: failed to resolve: use of undeclared type `BackendType`
reel>    --> src/backends/traits.rs:269:20
reel>     |
reel> 269 |         assert_eq!(BackendType::Jellyfin.to_string(), "Jellyfin");
reel>     |                    ^^^^^^^^^^^ use of undeclared type `BackendType`
reel>     |
reel> help: consider importing this enum
reel>     |
reel> 68  +     use crate::ui::dialogs::auth_dialog::BackendType;
reel>     |
reel> 
reel> error[E0433]: failed to resolve: use of undeclared type `BackendType`
reel>    --> src/backends/traits.rs:270:20
reel>     |
reel> 270 |         assert_eq!(BackendType::Local.to_string(), "Local Files");
reel>     |                    ^^^^^^^^^^^ use of undeclared type `BackendType`
reel>     |
reel> help: consider importing this enum
reel>     |
reel> 68  +     use crate::ui::dialogs::auth_dialog::BackendType;
reel>     |
reel> 
reel> error[E0433]: failed to resolve: use of undeclared type `BackendType`
reel>    --> src/backends/traits.rs:271:20
reel>     |
reel> 271 |         assert_eq!(BackendType::Generic.to_string(), "Generic");
reel>     |                    ^^^^^^^^^^^ use of undeclared type `BackendType`
reel>     |
```
is it possible to fix this with nixpkgs rust version?
