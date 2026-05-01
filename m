From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Fri, 01 May 2026 20:33:28 +0000
Message-ID: <511900.c4361504674@nixpkgs.nixlore.dev>
In-Reply-To: <511900@nixpkgs.nixlore.dev>
References: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900#issuecomment-4361504674
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qxg1wcwgg8s8hj4xizwp4bklnvx10wdn-deno-2.7.13` is also failing for me on `nixos-unstable` with:

```
% nix log /nix/store/qxg1wcwgg8s8hj4xizwp4bklnvx10wdn-deno-2.7.13.drv | tail -n 20
test runtime::ops::tests::test_op_async_sleep_error ... ok
test runtime::ops::tests::test_op_async_sleep ... ok
test runtime::ops::tests::test_op_async_result_impl ... ok

failures:

---- uv_compat::tests::tty_reset_mode_preserves_errno stdout ----

thread 'uv_compat::tests::tty_reset_mode_preserves_errno' (55553) panicked at libs/core/uv_compat/tests.rs:18:3:
assertion `left == right` failed
  left: -16
 right: 0


failures:
    uv_compat::tests::tty_reset_mode_preserves_errno

test result: FAILED. 399 passed; 1 failed; 2 ignored; 0 measured; 2 filtered out; finished in 5.25s

error: test failed, to rerun pass `-p deno_core --lib`
% 
```

edit: this worked on a rebuild, either a flaky a test or some other issue 🤷.
