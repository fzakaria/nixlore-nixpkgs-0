From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: uv
Date: Fri, 06 Feb 2026 22:03:35 +0000
Message-ID: <487564.c3862751861@nixpkgs.nixlore.dev>
In-Reply-To: <487564@nixpkgs.nixlore.dev>
References: <487564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487564#issuecomment-3862751861
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matdibu If the project is `pyproject.toml` based (and possibly contains a `uv.lock` file) that is preferred and picks up the correct `UV_PYTHON` executable.

But the problem is that in my experiments, whenever a `uv pip …` command becomes necessary (or anything besides `uv sync`) this fails, because then `uv` tries to use the python binary and environment pointed to by `UV_PYTHON` directly, instead of the generated virtualenv, that would otherwise be used without that variable being set.

I am not yet sure if this is the default behavior of all commands or just of some commands, but definitely for `uv pip …`
