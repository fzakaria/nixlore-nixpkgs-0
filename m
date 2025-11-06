From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: list-generations showing wrong "Build-date" after nix store optimise
Date: Thu, 06 Nov 2025 09:19:21 +0000
Message-ID: <435555.c3496097318@nixpkgs.nixlore.dev>
In-Reply-To: <435555@nixpkgs.nixlore.dev>
References: <435555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435555#issuecomment-3496097318
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking a further look at the issue that introduced `os.statx`, there are a few things to be aware of:

- Only supported for Linux 4.11+ and glibc 2.28+. The latter doesn't matter but I think we have older kernels still in the tree?
- It seems that `st_birthtime` can return `None`, at least in `tmpfs`: https://github.com/python/cpython/pull/140407 

So I think we will need to have some fallbacks here, using the current `os.stat` approach if for some reason `os.statx` is not available or if `statx_result.stx_btime` is unavailable. We may also want to use `statx_result.stx_btime_ns` instead for increased precision.

Here is the documentation of the new module: https://docs.python.org/dev/library/os.html#os.statx.
