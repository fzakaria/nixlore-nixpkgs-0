From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.114 -> 1.0.118
Date: Wed, 02 Dec 2026 09:44:56 +0000
Message-ID: <596417.c7341426492@nixpkgs.nixlore.dev>
In-Reply-To: <596417@nixpkgs.nixlore.dev>
References: <596417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596417#issuecomment-7341426492
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using Copilot (Claude Sonnet 5.5) to debug Copilot:

> It's an upstream regression in Copilot CLI, not a Nixpkgs packaging or environment problem. It started in pre-release `1.0.115-2`.
>
> I downloaded the official release tarballs and ran each one under tmux with the same Nix `nodejs`. Each run waited for the "Confirm folder trust" prompt, pressed Enter (the default "Yes"), and checked whether the prompt went away.
>
> | Version | Prompt dismissed by Enter? |
> |---|---|
> | 1.0.114-0, 1.0.114, 1.0.115-0, 1.0.115-1 | Yes |
> | 1.0.115-2, 1.0.115-3, 1.0.115-4, 1.0.115 | **No** |
> | 1.0.116 (and its pre-releases) | **No** |
> | 1.0.117 (and its pre-releases) | **No** |
> | 1.0.118 (and its pre-releases) | **No** |
>
> - **Packaging:** the Nixpkgs diff only changes the version and hashes. The same `package.nix` wrapper works with 1.0.114 and fails with 1.0.115-2 and later, so the wrapper isn't the cause.
> - **Cause:** the 1.0.115-2 release notes (the first release where it fails) include several folder-trust and startup changes. I haven't pinpointed which one, since the code is minified. One example is "Trusting a folder for the current session shows the MCP server reload summary only once."
> - **Existing issue:** I didn't find an upstream issue that matches.
> - **Test automation:** the tmux test covers the "Yes" option only. I didn't try "Yes, and remember" or confirm with a real terminal, though your manual repro matches what I saw. The test script is `/tmp/bis/t.sh`, and the downloaded versions are in `/tmp/bis/<version>/`.
>
> Your options:
> - File an upstream issue at github/copilot-cli saying the regression is between 1.0.115-1 and 1.0.115-2.
> - Hold or revert this Nixpkgs update. 1.0.114 is the last good release, but any bump past it has the bug. The tag for 1.0.119-4 exists upstream, but I haven't tested it.
