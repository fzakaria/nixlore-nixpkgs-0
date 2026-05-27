From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop: Broken authentication since 3.5.xx
Date: Wed, 27 May 2026 12:05:40 +0000
Message-ID: <524797.c4554325923@nixpkgs.nixlore.dev>
In-Reply-To: <524797@nixpkgs.nixlore.dev>
References: <524797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524797#issuecomment-4554325923
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the bug:

- During the [build](https://github.com/NixOS/nixpkgs/blob/0c1ac34649761ff10185effe6dc6ef2aee3d2f1d/pkgs/by-name/gi/github-desktop/package.nix#L103), the thin wrapper around nixpkgs' git build `app/node_modules/dugite/git/bin/git` is written, but the rest (notably `libexec`) isn't copied...
- Git in nixpkgs isn't wrapped with `GIT_EXEC_PATH` or whatever, but just looks relative to the `git` executable to find the auxillary git commands.
- `github-desktop` [copies the `[...]/dugite/git` directory verbatim into the final package](https://github.com/desktop/desktop/blob/f2ec5a1f5f60400a0440d3d4522a4ee1a43801bd/script/build.ts#L414-L421), and hence the libexec scripts are still missing.

I can't set `GIT_EXEC_PATH` [here](https://github.com/NixOS/nixpkgs/blob/0c1ac34649761ff10185effe6dc6ef2aee3d2f1d/pkgs/by-name/gi/github-desktop/package.nix#L103) directly either, since `github-desktop` introduces a novel `libexec/git-credential-desktop` command. Right. So I'll just try to link everything from libexec into `dugite/git/libexec`...
