From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: 5.3.0 -> 6.0.2
Date: Fri, 09 Oct 2026 21:21:20 +0000
Message-ID: <571498.rc4234648128@nixpkgs.nixlore.dev>
In-Reply-To: <571498.rc4217406158@nixpkgs.nixlore.dev>
References: <571498@nixpkgs.nixlore.dev> <571498.rc4217406158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571498#discussion_r4234648128
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix

Thanks for the upstream PR. Bumped to 6.0.2, so the vendored patch and `applyPatches` are not needed, and took the rest of your cleanup: `tag`, `lib.getExe nodejs`, `versionCheckHook`, and only `lib/cli.mjs` in `$out/lib`. I also switched to `pnpm_12`: the 6.0.2 lockfile is accepted by 12.9 (and `pnpm_11` now rejects it).

Rebuilt, `tests.version` passes, and I tried it again by hand in Vim (diagnostics and completion on a `.ts` file).

Claude Code (claude-opus-5-5) made the change and wrote this comment; I reviewed the diff and did the test by hand.
