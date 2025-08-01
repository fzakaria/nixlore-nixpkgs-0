From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uv: init
Date: Fri, 01 Aug 2025 18:35:49 +0000
Message-ID: <429813.c3145431023@nixpkgs.nixlore.dev>
In-Reply-To: <429813@nixpkgs.nixlore.dev>
References: <429813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429813#issuecomment-3145431023
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR description, and followup comment by this PR's author, are IMHO inaccurate. 

> [uv](https://github.com/astral-sh/uv) currently doesn't work on NixOS.

`uv` is working fine. The "error" is caused by using a Python that is a "dynamically linked executable intended for generic
Linux environments", that has been fetched by `uv` (as shown by the path in the error message), which is therefore not going to run on NixOS.

My recommended solution could be `UV_PYTHON=${python313-from-nixpkgs} uv run foobar`. Per the docs;
> [UV_PYTHON](https://docs.astral.sh/uv/reference/environment/#uv_python) Equivalent to the --python command-line argument. If set to a path, uv will use this Python interpreter for all operations.

This could even be written into a `.env` file, which will take away the effort of supplying `UV_PYTHON` to the command line manually every time you want to run something.

Alternatively, use `uv2nix` during development, which will make use of the `uv.lock` in your project to fetch the desired dependencies, and allow you to `nix run` your projects.
[The example here](https://pyproject-nix.github.io/uv2nix/usage/hello-world.html) also makes use of `UV_PYTHON`, so I think this is a better approach than making a separate NixOS module for `uv`.
