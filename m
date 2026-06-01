From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.43.0 -> 0.44.1
Date: Mon, 01 Jun 2026 06:20:24 +0000
Message-ID: <525473.c4590051204@nixpkgs.nixlore.dev>
In-Reply-To: <525473@nixpkgs.nixlore.dev>
References: <525473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525473#issuecomment-4590051204
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current upstream implementation falls back to the system `PATH` for `rg`, but requires passing an [`isTrustedSystemPath`](https://github.com/google-gemini/gemini-cli/blob/v0.44.0/packages/core/src/utils/paths.ts#L525) check, which will fail in Nix currently.

Does it actually resolve the symlink? If not, then it should try to match against one of the profiles dirs, like `/etc/profiles` or `/run/current-system` or similar, no? Or for home-manager folks, a profile local to their `$HOME`.
