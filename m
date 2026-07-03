From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openclaw: 2026.6.5 -> 2026.6.11
Date: Fri, 03 Jul 2026 15:04:11 +0000
Message-ID: <538045.c4877508532@nixpkgs.nixlore.dev>
In-Reply-To: <538045@nixpkgs.nixlore.dev>
References: <538045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538045#issuecomment-4877508532
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you using the latest version of nixpkgs-build-gha? Why there's still x86_64-darwin?

It is up to date, but I maintain some changes to be able to build this specific package which requires allowing insecure packages to build. I should remove the x86 darwin.

---

The error seems to be, again, some mismatch with pnpm 11. 

Following is from the `x86_64-linux` build:
```
  openclaw-pnpm-deps> (node:26934) ExperimentalWarning: SQLite is an experimental feature and might change at any time
  openclaw-pnpm-deps> (Use `node --trace-warnings ...` to show where the warning was created)
  openclaw-pnpm-deps> fixupPhase completed in 57 seconds
  error: hash mismatch in fixed-output derivation '/nix/store/jfdfhm50j8wjiwbnida02khwbca06cz7-openclaw-pnpm-deps.drv':
           specified: sha256-6I/Sk2s0TwKnFKqoIKbmzmPeUK2HHaAcq0Zu6iBRtpY=
              got:    sha256-WvMphvtdimFXIx6kTQ5DMW9dcXS1tcFu2v3W1aiiW+4=
  error: Cannot build '/nix/store/imfi1044z888gqxx5icvj8n383gpmkcp-openclaw-2026.6.11.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/9r717gqq0pbn8gxvk33qjq652yz2wi1n-openclaw-2026.6.11
  error: Build failed due to failed dependency
  error: Cannot build '/nix/store/x036fzyhifi0xwlbd3xk2wz3mwn2p65n-review-shell.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/45flbwl0dcwy3l5c4vysxcj6rnzf39g7-review-shell
  error: Build failed due to failed dependency
  1 package failed to build:
  openclaw
  
  error: build log of '/nix/store/imfi1044z888gqxx5icvj8n383gpmkcp-openclaw-2026.6.11.drv^*' is not available
  ```
