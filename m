From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lux-cli: 0.32.0 -> 0.33.3
Date: Thu, 02 Jul 2026 07:52:11 +0000
Message-ID: <535002.c4863452046@nixpkgs.nixlore.dev>
In-Reply-To: <535002@nixpkgs.nixlore.dev>
References: <535002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535002#issuecomment-4863452046
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

latest version seem to build failure for me:
```
test run_lua::tests::test_run_lua ... ok

failures:

---- format::tests::test_format_subdir_inherits_workspace_config stdout ----

thread 'format::tests::test_format_subdir_inherits_workspace_config' (53341) panicked at lux-cli/src/format.rs:342:48:
called `Result::unwrap()` on an `Err` value: FixtureError { kind: Walk, cause: Some(Os { code: 2, kind: NotFound, message: "No such file or directory" }) }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    format::tests::test_format_subdir_inherits_workspace_config

test result: FAILED. 19 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.05s

error: test failed, to rerun pass `--lib`
error: Cannot build '/nix/store/2k445vpmxzfv0gzc92bds8v4fn6slbfa-lux-cli-0.33.3.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/8wqkbsd3hj5hfqr85abjvj6hslrbacqp-lux-cli-0.33.3
error: Cannot build '/nix/store/3nw2bgqrkwkymjg1xpz293ykvq0k395z-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7r33mg26ypn0xcahad6dz2f5p4f1prb2-system-path
error: Build failed due to failed dependency
error: Cannot build '/nix/store/rhp2q8nq6631xn87dcj1n5mrnqlhr3hx-X-Restart-Triggers-polkit.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c97cii1cfpa05biv8v5g1460122r12v5-X-Restart-Triggers-polkit
error: Cannot build '/nix/store/y22qaggxmk6zizm034hikr5zdr2wqbjr-dbus-1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rpi14g22c5lxakmh8zkrb8n7d33jdlsx-dbus-1
error: Cannot build '/nix/store/rf0pkb7xccl1lj8irqdv3ya7ka04wa0l-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/laq20xwiis5ahqalf9xbnqabyaqsmw8s-etc
error: Cannot build '/nix/store/3l80lqgls5sb9i5p10l1nh0ignpab9ws-nixos-system-laptop-26.11pre1024265.b5aa0fbd5389.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/05mlg100cqll4r0i6wv1f0nlskkz8flv-nixos-system-laptop-26.11pre1024265.b5aa0fbd5389
error: Cannot build '/nix/store/8ccmi98bgq12v5plaf0x6cfpdj3j9ygi-unit-accounts-daemon.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jg9jqlxdp87z2ipnmsj55pva48ggv9vb-unit-accounts-daemon.service
error: Build failed due to failed dependency
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
