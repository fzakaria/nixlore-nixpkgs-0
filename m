From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hygg: init at 0.1.19
Date: Sun, 05 Oct 2025 18:15:21 +0000
Message-ID: <448907.c3369231132@nixpkgs.nixlore.dev>
In-Reply-To: <448907@nixpkgs.nixlore.dev>
References: <448907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448907#issuecomment-3369231132
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> thread &#x27;test_stdin_processing&#x27; panicked at hygg/tests/integration_test.rs:293:7:
> hygg should have exited when stdout is not a TTY
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> ```
> 
> Hmm, we could investigate to get more information on what is causing the test to fail. Then it might be nice to report it upstream. We might set platforms anyway, and not have `x86_64-darwin` if this is too complex and taking too long

```rust
  match child.try_wait() {
    Ok(Some(status)) => {
      // Process exited on its own - good
      assert!(status.code().is_some(), "hygg should exit cleanly");
    }
    Ok(None) => {
      // Still running - kill it
      child.kill().expect("Failed to kill hygg process");
      panic!("hygg should have exited when stdout is not a TTY");
    }
    Err(e) => panic!("Failed to check hygg status: {}", e),
  }
```
taking a look at that snippet it kinda seems like its just taking too long to get killed
