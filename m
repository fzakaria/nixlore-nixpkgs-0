From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dix: 1.4.2 -> 2.0.0
Date: Thu, 04 Jun 2026 23:17:46 +0000
Message-ID: <528159.c4626807082@nixpkgs.nixlore.dev>
In-Reply-To: <528159@nixpkgs.nixlore.dev>
References: <528159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528159#issuecomment-4626807082
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried setting env.TMPDIR = "/tmp"; in the recipe, but it didn't help fully:

```
failures:

---- store::nix_command::tests::test_query_closure_size stdout ----

thread 'store::nix_command::tests::test_query_closure_size' (1912) panicked at crates/dix/src/store/nix_command.rs:344:8:
called `Result::unwrap()` on an `Err` value: Encountered error while executing nix command

Caused by:
    No such file or directory (os error 2)

Location:
    crates/dix/src/store/nix_command.rs:200:6

---- store::nix_command::tests::test_query_dependents stdout ----

thread 'store::nix_command::tests::test_query_dependents' (1914) panicked at crates/dix/src/store/nix_command.rs:371:8:
called `Result::unwrap()` on an `Err` value: No such file or directory (os error 2)

Location:
    crates/dix/src/store/nix_command.rs:84:15
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- store::nix_command::tests::test_query_system_derivations stdout ----

thread 'store::nix_command::tests::test_query_system_derivations' (1917) panicked at crates/dix/src/store/nix_command.rs:355:8:
called `Result::unwrap()` on an `Err` value: No such file or directory (os error 2)

Location:
    crates/dix/src/store/nix_command.rs:84:15

---- store::nix_command::tests::test_query_closure_path_info stdout ----

thread 'store::nix_command::tests::test_query_closure_path_info' (1911) panicked at crates/dix/src/store/nix_command.rs:387:8:
called `Result::unwrap()` on an `Err` value: Encountered error while executing nix command

Caused by:
    No such file or directory (os error 2)

Location:
    crates/dix/src/store/nix_command.rs:200:6
```
