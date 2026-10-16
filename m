From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: fix e2e tests in unsandboxed darwin builds
Date: Fri, 16 Oct 2026 09:41:40 +0000
Message-ID: <574509.c6212688383@nixpkgs.nixlore.dev>
In-Reply-To: <574509@nixpkgs.nixlore.dev>
References: <574509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574509#issuecomment-6212688383
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@attilaolah's aarch64-darwin failure is real: `NOSYSBASHRC` from `preCheck` never reaches the shell. The test harness clears the environment before it starts bash (`env_clear()` in `FreshEnv::atuin` and `PtyShell::spawn`, `crates/atuin/tests/common/`), and passes only its own list of variables.

1304fdf1d sets `ATUIN_E2E_BASH` instead. The tests read it before the environment is cleared. It points to a wrapper that sets `NOSYSBASHRC=1` and execs `bashInteractive`. The wrapper is named `bash`, because `pty-proxy` selects the shell integration from the file name (`shell_from_name`). The same override also covers the `bash_preexec` cases in `e2e_pty`, which failed the same way after `e2e_capture`.

Tested on an unsandboxed aarch64-darwin builder that failed with the previous commit: `filtered_commands_leave_no_captured_output ... ok`, and all `*_bash_preexec_*` tests pass. x86_64-linux also passes.

The suggested comment from @SuperSandro2000 was already applied. I kept it and added two lines about why the wrapper is needed.
