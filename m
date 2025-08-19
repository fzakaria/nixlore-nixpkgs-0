From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Tue, 19 Aug 2025 09:56:36 +0000
Message-ID: <433363.rc2284749172@nixpkgs.nixlore.dev>
In-Reply-To: <433363.rc2275565719@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev> <433363.rc2275565719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#discussion_r2284749172
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/ohsome-planet/package.nix b/pkgs/by-name/oh/ohsome-planet/package.nix
> @@ -0,0 +1,57 @@
> +{ lib, maven, fetchFromGitHub, jdk21, makeWrapper }:

Thanks a lot for useful review 🙇 !

I added following script to my git hooks so that this should not happen again:
```sh
$ cat .git/hooks/pre-commit
#!/usr/bin/env bash

# Get changed .nix files in the last two commits
files=$(git diff HEAD HEAD~2 --name-only -- '*.nix')

if [ -n "$files" ]; then
  # Format the files
  nixfmt $files
  # Add formatted files back to the commit
  git add $files
fi
```
