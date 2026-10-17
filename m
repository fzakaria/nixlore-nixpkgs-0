From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rea: init at 6.5.0
Date: Sat, 17 Oct 2026 19:08:36 +0000
Message-ID: <574658.c6239241674@nixpkgs.nixlore.dev>
In-Reply-To: <574658@nixpkgs.nixlore.dev>
References: <574658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574658#issuecomment-6239241674
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @maxbrunet for the thorough review — and for verifying on aarch64-darwin and through the update path!

All suggestions applied:

- Switched to `fetchFromGitHub` on the `rea-agents-*` release tag: one fetcher replaces the npm tarball + separate lockfile fetch, and `dist/` is now built from source via the `compile` script (no turbo needed).
- Installed the bundled skill by explicitly calling the `installSkill` helper from the `installAgentSkills` hook (the `skills/` directory is generated in `postBuild`); `dontInstallAgentSkills = true` disables the hook's automatic pickup so the repo's dev-facing `.agents/skills` stay out of the output.
- Installed shell completions for bash/fish/nushell/zsh via `installShellCompletion` from the `installShellFiles` hook (the `completions` subcommand is provided by the `incur` CLI framework, so it works even though rea's own command table doesn't list it).
- `procps` wrap is now Linux-only.
- Replaced the custom `update.sh` with `nix-update-script`, which follows the `rea-agents-*` tags and refreshes `version`, `hash`, and `npmDepsHash` in one run.
- Added darwin to `platforms`.

Verified locally on x86_64-linux: full build, `rea --version`, `rea doctor`, and `rea completions` for all four shells; skill and completions land under `$out/share` as expected.
