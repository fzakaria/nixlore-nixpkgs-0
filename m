From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nushell (mac)
Date: Mon, 23 Feb 2026 14:20:07 +0000
Message-ID: <485915.c3945045925@nixpkgs.nixlore.dev>
In-Reply-To: <485915@nixpkgs.nixlore.dev>
References: <485915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485915#issuecomment-3945045925
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I was trying to run `mingw_w64_headers` package update I got this:
```
test shell::pipeline::commands::internal::variable_scoping::access_variables_in_scopes ... ok

failures:

---- shell::environment::env::path_is_a_list_in_repl stdout ----
=== stderr
Error:   × I/O error: Operation not permitted (os error 1)



thread 'shell::environment::env::path_is_a_list_in_repl' (3295810) panicked at tests/shell/environment/env.rs:281:5:
assertion failed: actual.out.ends_with("path:list<string>")
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    shell::environment::env::path_is_a_list_in_repl

test result: FAILED. 1577 passed; 1 failed; 27 ignored; 0 measured; 8 filtered out; finished in 61.39s

error: test failed, to rerun pass `--test main`
```
This is while I am on https://github.com/Eveeifyeve/nixpkgs/tree/fix-mingw-updatescript I don't think this issue is fixed.

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/8rqf4w66r61rp58ffqnpjni2zlg4cyhs-source`

UPDATE: I am just going update my system channel, see if that fixes it.
