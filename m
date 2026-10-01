From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: 0.74.0 -> 0.79.0
Date: Thu, 01 Oct 2026 16:50:52 +0000
Message-ID: <564268.c5936185841@nixpkgs.nixlore.dev>
In-Reply-To: <564268@nixpkgs.nixlore.dev>
References: <564268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564268#issuecomment-5936185841
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got this build error on darwin:
```
error: Cannot build '/nix/store/pxyhnil3dbajrg5f6741hhw2bcggfqzw-nono-0.78.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/ilw5j8z1mgvbbyly85i88phizmy6q817-nono-0.78.0
       Last 25 log lines:
       > test write_glob_grants_write_not_read ... FAILED(B
       >
       > failures:
       >
       > ---- write_glob_grants_write_not_read stdout ----
       >
       > thread 'write_glob_grants_write_not_read' (13414528) panicked at crates/nono-test-support/src/cli.rs:511:9:
       > expected success: write-only glob must grant write
       > command: nono run --profile /nix/var/nix/builds/nix-43355-3606254603/source/crates/nono-cli/target/test-artifacts/nono-glob-write-mode-it-cSMeAC/home/glob-write-mode.json -- /bin/sh -c echo new > /nix/var/nix/builds/nix-43355-3606254603/source/crates/nono-cli/target/test-artifacts/nono-glob-write-mode-it-cSMeAC/workspace/out/result.txt
       > exit: Some(1)
       > stdout:
       > stderr:
       >   nono v0.78.0
       >   Skipping CWD prompt (non-interactive). Use --allow-cwd to include working directory.
       > nono: Sandbox initialization failed: Refusing to grant '/nix' (source: group:system_read_macos) because it overlaps protected nono state root '/nix/var/nix/builds/nix-43355-3606254603/source/crates/nono-cli/target/test-artifacts/nono-glob-write-mode-it-cSMeAC/home/.nono'.
       >
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     write_glob_grants_write_not_read
       >
       > test result: FAILED(B. 0 passed; 1 failed; 0 ignored; 0 measured; 2 filtered out; finished in 0.03s
       >
       > error: test failed, to rerun pass `-p nono-cli --test glob_access_run`
       For full logs, run:
         nix log /nix/store/pxyhnil3dbajrg5f6741hhw2bcggfqzw-nono-0.78.0.drv


```
