From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leaf-markdown-viewer: init at 1.28.3
Date: Fri, 09 Oct 2026 12:13:20 +0000
Message-ID: <564648.c6080647399@nixpkgs.nixlore.dev>
In-Reply-To: <564648@nixpkgs.nixlore.dev>
References: <564648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564648#issuecomment-6080647399
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RivoLink,  thanks for the ping, and for writing leaf in the first place.

One clarification on the `7.unmaintained` label: it is not saying this PR lacks a
maintainer. The label is evaluated against the base branch, where the package does not
exist yet, so it lands on essentially every new-package PR regardless of what the PR
adds. This one already sets `maintainers = [ rhousand ]`. Nothing to fix, and no need to
wait for a merge on that account.

I have bumped the package to 1.28.3 and force-pushed, since 1.28.2 had gone stale:

- built on x86_64-linux and aarch64-darwin, the latter with `sandbox = true`
- 511 tests pass on both, up from 437 at 1.28.2
- `leaf --version` reports 1.28.3
- bash, fish, nushell, zsh and PowerShell completions all install
- `nixpkgs-vet` validates

The `postPatch` that disables `leaf --update` still applies cleanly over your 1.28.3
changes to `src/main.rs`. It is there because the self-updater overwrites its own binary,
which cannot work from the read-only Nix store, so it now exits with a message pointing at
the Nix configuration instead of failing with a permission error.

On maintainership: if you would like to be listed now rather than in a follow-up PR, I am
happy to add you to this one. That needs an entry in `maintainers/maintainer-list.nix`,
for which I would need your GitHub numeric ID and the name and optional email you want
listed. Your comment here is sufficient public consent. Equally fine to keep it as a
separate PR afterwards if you prefer, I just did not want you doing extra work for
something that can ride along.

> [!NOTE]
> **AI-assisted review.** Drafted with Claude Code (Claude Opus 5), then manually
> reviewed and verified before posting.
