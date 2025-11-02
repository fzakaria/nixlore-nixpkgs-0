From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: 0.14.7 -> 0.15.3
Date: Sun, 02 Nov 2025 10:08:57 +0000
Message-ID: <457421.c3477824880@nixpkgs.nixlore.dev>
In-Reply-To: <457421@nixpkgs.nixlore.dev>
References: <457421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457421#issuecomment-3477824880
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow not surprised:

```
$ nix build --file /nix/store/mz5a43kk4ll8ia06wrf159gj3xrzvscn-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/brian/.cache/nixpkgs-review/pr-457421/nixpkgs nixpkgs-overlays=/tmp/brian/nix-shell-196463-0/tmpxhwx2b56' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/brian/.cache/nixpkgs-review/pr-457421/nixpkgs --argstr nixpkgs-config-path /tmp/brian/nix-shell-196463-0/tmp9vzzvwie.nix --argstr attrs-path /home/brian/.cache/nixpkgs-review/pr-457421/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: builder for '/nix/store/lcpdfljb4b9xgh97mj106nd6zkplj533-openobserve-0.15.3.drv' failed with exit code 101;
       last 25 log lines:
       > ---- handler::http::request::search::saved_view::tests::test_create_view_post stdout ----
       >
       > thread 'handler::http::request::search::saved_view::tests::test_create_view_post' panicked at src/handler/http/request/search/saved_view.rs:243:9:
       > assertion failed: resp.status().is_success()
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       > ---- service::logs::bulk::tests::test_ingest_basic_functionality stdout ----
       >
       > thread 'service::logs::bulk::tests::test_ingest_basic_functionality' panicked at src/service/schema.rs:586:18:
       > called `Result::unwrap()` on an `Err` value: Message("Error getting schema: DbError# error error returned from database: (code: 1) no such table: meta performing operation on key /schema/test-org/logs/test_stream")
       >
       > ---- service::metadata::trace_list_index::tests::test_write stdout ----
       >
       > thread 'service::metadata::trace_list_index::tests::test_write' panicked at src/service/metadata/trace_list_index.rs:181:14:
       > called `Result::unwrap()` on an `Err` value: Message("Error getting schema: DbError# error error returned from database: (code: 1) no such table: meta performing operation on key /schema/default/metadata/trace_list_index")
       >
       >
       > failures:
       >     handler::http::request::search::saved_view::tests::test_create_view_post
       >     service::logs::bulk::tests::test_ingest_basic_functionality
       >     service::metadata::trace_list_index::tests::test_write
       >
       > test result: FAILED. 1743 passed; 3 failed; 5 ignored; 0 measured; 3 filtered out; finished in 1.04s
       >
       > error: test failed, to rerun pass `--lib`
       For full logs, run:
         nix log /nix/store/lcpdfljb4b9xgh97mj106nd6zkplj533-openobserve-0.15.3.drv
error: 1 dependencies of derivation '/nix/store/nffjm6bcmfzvzi92gd9jvi2p8pfxg5ba-review-shell.drv' failed to build
```

I think there is clearly some randomness going on with the tests, I built it fine early today.

Will look again tomorrow.
