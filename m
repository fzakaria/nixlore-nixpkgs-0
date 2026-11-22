From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage-ui: init at 0.14.0
Date: Sun, 22 Nov 2026 02:32:34 +0000
Message-ID: <580190.r6009771418@nixpkgs.nixlore.dev>
In-Reply-To: <580190@nixpkgs.nixlore.dev>
References: <580190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580190#pullrequestreview-6009771418
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on `x86_64-linux` against PR head `d1ab63e`.

* The package builds successfully, and the Go test suite runs as part of the `checkPhase`; all 11 packages pass.
* I also performed a runtime test using a disposable Garage 2.5.0 instance on loopback, running `garage-ui` as a `DynamicUser` with `WorkingDirectory=/`.
* The UI is served successfully (`/` returns HTTP 200), JavaScript assets are served from `share/garage-ui`, and `/api/v1/health` reports `healthy` with version `0.14.0`.
* This confirms that the wrapper works correctly with `GARAGE_UI_SERVER_FRONTEND_PATH`. There is no longer any need to place the working directory in the Nix store, as the package I currently use locally does.
* nixpkgs provides `go-swag` 1.16.6, which exactly matches the version required by `backend/go.mod` in v0.14.0, so a separately built `swag`, as in my local package, is not needed.

One minor, non-blocking observation: The comment says that the environment variable "overrides" `server.frontend_path`. Strictly speaking, `--set-default` means that an explicitly configured environment variable takes precedence, which is also the intended behaviour. So this is more of a clarification than an actual issue.

Overall, everything looks good to me. Tested successfully.

The testing and analysis were done with the help of Claude Code (Claude Opus 5.5); I wrote this review in German and machine-translated it.

Reviewed-by: tioan <tioan@users.noreply.github.com>
