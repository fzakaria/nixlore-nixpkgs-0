From: "tjarratt" <tjarratt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openobserve
Date: Mon, 29 Sep 2025 08:03:38 +0000
Message-ID: <447106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447106
X-GitHub-Login: tjarratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix shell nixpkgs#openobserve` on current nixpkgs unstable on a Mac (linux is fine)

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building '/nix/store/6nw1g3i4dqabfbydisaz5fd9sdzjwrcs-openobserve-0.14.0.drv'...
error: builder for '/nix/store/6nw1g3i4dqabfbydisaz5fd9sdzjwrcs-openobserve-0.14.0.drv' failed with exit code 101;
       last 25 log lines:
       > test service::users::tests::test_post_user ... ok
       > test service::organization::tests::test_organization ... ok
       > test handler::http::auth::validator::tests::test_validate ... ok
       >
       > failures:
       >
       > ---- handler::http::request::search::saved_view::tests::test_create_view_post stdout ----
       >
       > thread 'handler::http::request::search::saved_view::tests::test_create_view_post' panicked at src/handler/http/request/search/saved_view.rs:248:9:
       > assertion failed: resp.status().is_success()
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       > ---- service::metadata::trace_list_index::tests::test_write stdout ----
       >
       > thread 'service::metadata::trace_list_index::tests::test_write' panicked at src/service/metadata/trace_list_index.rs:188:14:
       > called `Result::unwrap()` on an `Err` value: Message("Error getting schema: DbError# error error returned from database: (code: 1) no such table: meta performing operation on key /schema/default/metadata/trace_list_index")
       >
       >
       > failures:
       >     handler::http::request::search::saved_view::tests::test_create_view_post
       >     service::metadata::trace_list_index::tests::test_write
       >
       > test result: FAILED. 170 passed; 2 failed; 4 ignored; 0 measured; 1 filtered out; finished in 0.13s
       >
       > error: test failed, to rerun pass `--lib`
       For full logs, run:
         nix log /nix/store/6nw1g3i4dqabfbydisaz5fd9sdzjwrcs-openobserve-0.14.0.drv
error: 1 dependencies of derivation '/nix/store/2933s2y5bdxwh2kw5gyj288s8j489q0b-nix-shell-env.drv' failed to build
```

### Additional context

The package builds just fine on a linux machine with the following output from `nix-shell -p nix-info --run "nix-info -m"`

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.11 (Xantusia), 25.11.20250701.d31a91c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/d6npj0y2505nyclxa19v04hvvkdmkmkj-source`

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/7iyyc1gmzkq6kis6zsbzr7di08g4jvbh-source`

### Notify maintainers


@happysalada 

The failure appears to be a test that doesn't pass on Mac OS X at all. I've identified a workaround where we add this to the list of skipped tests with the `checkFlags` attr. If that seems reasonable, let me know and I'll issue a PR for it.


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447106
