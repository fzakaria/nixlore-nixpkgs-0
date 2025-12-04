From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.1-alpha.29 -> 0.0.1-alpha.31
Date: Thu, 04 Dec 2025 14:16:06 +0000
Message-ID: <467553.c3612475735@nixpkgs.nixlore.dev>
In-Reply-To: <467553@nixpkgs.nixlore.dev>
References: <467553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467553#issuecomment-3612475735
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me on `x86_64-linux`:
```
failures:

---- python_environment::ty_environment_is_system_not_virtual stdout ----

thread 'python_environment::ty_environment_is_system_not_virtual' (11605) panicked at /build/ty-0.0.1-alpha.31-vendor/insta-cmd-0.6.0/src/spawn.rs:103:27:
called `Result::unwrap()` on an `Err` value: Os { code: 26, kind: ExecutableFileBusy, message: "Text file busy" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- python_environment::ty_environment_and_discovered_venv stdout ----

thread 'python_environment::ty_environment_and_discovered_venv' (11599) panicked at /build/ty-0.0.1-alpha.31-vendor/insta-cmd-0.6.0/src/spawn.rs:103:27:
called `Result::unwrap()` on an `Err` value: Os { code: 26, kind: ExecutableFileBusy, message: "Text file busy" }


failures:
    python_environment::ty_environment_and_discovered_venv
    python_environment::ty_environment_is_system_not_virtual

test result: FAILED. 91 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.23s

error: test failed, to rerun pass `-p ty --test cli`
```
