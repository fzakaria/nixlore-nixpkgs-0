From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sage
Date: Sat, 25 Jul 2026 17:52:16 +0000
Message-ID: <545171.c5079676270@nixpkgs.nixlore.dev>
In-Reply-To: <545171@nixpkgs.nixlore.dev>
References: <545171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545171#issuecomment-5079676270
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @t0yv0! I think the bottleneck here is deciding whether we should:

- keep using the `sagelib` name, either by setting  `dontCheckPythonMetadata = true;` or by patching upstream's `pyproject.toml` to rename "sagemath" to "sagelib";
- fully rename `sagelib` to `sagemath`, as in https://github.com/collares/nixpkgs/commit/98d4a05966fc167f3d58c8c29e3da756bbaeb797 (14 changes and one file rename);
- use a hybrid approach, such as the one you're proposing.

The arguments I can think of are:

- The "sagelib" name seems to be used a lot upstream: [src/README.rst](https://github.com/sagemath/sage/blob/develop/src/README.rst) says "This directory contains sagelib (i.e., Sage, the Python library; in contrast to Sage, the distribution)", and `sagelib` appears 69 times in the repo (but maybe the name is in the process of being deprecated, since mkoeppe left?).
- Moreover, the source-only "sagemath" PyPI package is the full repo, including the `build` directory (i.e., Sage-the-distro), not what I would think as "sagelib".
- I also think having two packages called "sage" and "sagemath" would be confusing, even if "sagemath" is not directly accessible from `pkgs`. 

For these reasons, I'm tempted to keep using `sagelib` as the Python package name, and just enable `dontCheckPythonMetadata = true;`. But I like the version check hook, and that would disable it as well.

That is to say, I think the inconsistency introduced in #545640 is not ideal, but I can't decide on a better approach. Maybe I should just merge that and revisit the decision in the near future.
