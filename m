From: "thomX75" <thomX75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsuae-launcher: 3.1.70 -> 3.2.35
Date: Sat, 21 Nov 2026 23:10:34 +0000
Message-ID: <591446.c7070695984@nixpkgs.nixlore.dev>
In-Reply-To: <591446@nixpkgs.nixlore.dev>
References: <591446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591446#issuecomment-7070695984
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, switched to fetchFromGitHub (tag v3.2.35).

I compared the installed output with the previous build from the release
tarball: ignoring compiled .pyc files, all installed files are identical.
The only differences are the egg-info directory name (the git checkout's
setup.py seems to use a different package name than the tarball's), an
extra top-level __init__.py from the repository, and the wrapper script
(which embeds its own store path). The launcher starts and works.

Unrelated to this change: at startup it prints import errors for
`lhafile` and `distutils` (removed in Python 3.12). The previous build
printed the same, so nothing regressed.
