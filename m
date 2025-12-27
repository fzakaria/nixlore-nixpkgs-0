From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rendercv: 2.2 -> 2.6
Date: Sat, 27 Dec 2025 14:54:29 +0000
Message-ID: <469691.c3694025104@nixpkgs.nixlore.dev>
In-Reply-To: <469691@nixpkgs.nixlore.dev>
References: <469691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469691#issuecomment-3694025104
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would be cool to add autocompletion as well, via `--install-completion`. will try the software a bit.

I agree. The problem is that rendercv uses a Python library called typer that offers `--install-completion` options, but is not compatible with the dedicated Nix `installShellCompletion` function. Typer doesn't write to the process's standard output and uses shellingham to detect the shell by trying to find a viable shell among the process's parents, which is always bash when using `installShellCompletion`.

I tried to use `typer-slim` instead of `typer`, but was unable to build `rendercv`. I also tried to build `typer` without shellingham using `overridePythonAttrs`, but that didn't work either.

One solution could running `rendercv --install-completion` with the different shells (bash, fish, zsh) as parent process, removing useless generated files, then creating the final directories and copying the generated completion files to the final directories. But it feels dirty.

If someone has a more compliant solution we could add the autocompletion.
