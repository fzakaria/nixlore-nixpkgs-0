From: "binexe1113" <binexe1113@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Mon, 21 Sep 2026 21:08:38 +0000
Message-ID: <551713.c5767545081@nixpkgs.nixlore.dev>
In-Reply-To: <551713@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#issuecomment-5767545081
X-GitHub-Login: binexe1113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


  Startup/MCP test results for `6a5cb1eaafa9fd6aa9ba9c3427babdb9d0f54688` (`26.915.31945`) on NixOS 26.11pre, x86_64-linux, in a
  Wayland session.

  ```sh
  env NIXPKGS_ALLOW_UNFREE=1 nix-build -A chatgpt
  ./result/bin/chatgpt
  ```

  The build command exited successfully using an existing Nix store output; this was not a clean rebuild. Launched without `steam-
  run`, the app logged a loaded main window and a successful local app-server handshake with Codex CLI 0.155.1.

  A custom MCP configured with `command = "npx"` failed at startup with:

  ```text
  MCP startup failed: No such file or directory (os error 2)
  ```

  The package wrapper adds `nodejs-slim` to `PATH`, and that dependency's `bin` directory contains only `node`. A separate executable
  lookup check using the wrapper's PATH prefix plus the test shell's PATH ran `node --version` successfully (`v24.20.0`), while
  spawning `npx --version` returned `ENOENT`.

  This supports missing `npx` as the explanation for this startup failure. Supplying npm/npx and retesting the MCP has not yet been
  done. Is npm/npx intended to be a user-provided dependency, or could it be included in the application's runtime PATH?

  Successful login, a completed conversation, and opening a Git-backed thread through the UI were not verified in this run.
  
  Disclosure: LLMs assisted with test execution, writing, and log inspection, verified by hand before posting
