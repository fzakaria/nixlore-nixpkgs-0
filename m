From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: 5.3.0 -> 6.0.2
Date: Thu, 08 Oct 2026 22:09:39 +0000
Message-ID: <571498.rc4224642442@nixpkgs.nixlore.dev>
In-Reply-To: <571498.rc4217406158@nixpkgs.nixlore.dev>
References: <571498@nixpkgs.nixlore.dev> <571498.rc4217406158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571498#discussion_r4224642442
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix

Done, dropped the `node_modules` level: it now installs to `$out/lib/typescript-language-server`. I kept `package.json` next to `lib/` because `cli.mjs` reads `../package.json` for `--version`, so it cannot sit alone in `$out/lib`.

Rebuilt, `tests.version` passes, and I tried it again by hand in Vim (diagnostics and completion on a `.ts` file).

Claude Code (claude-opus-5-5) made the change and wrote this comment; I reviewed the diff and did the test by hand.
