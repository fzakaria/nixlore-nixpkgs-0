From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 15 Sep 2025 14:46:25 +0000
Message-ID: <441728.rc2349256008@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2348594960@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2348594960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2349256008
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -78,13 +100,47 @@ buildPythonPackage rec {
> [...]
> +          import os
> +          os.environ["CC"] = "${stdenv.cc}/bin/gcc"
> +          os.environ["CXX"] = "${stdenv.cc}/bin/g++"
> +
> +          import sys
> +          sys.path.insert(0, "${testSrc}")
> +
> +          ${builtins.readFile "${testSrc}/tests/qlora/test_unsloth_qlora_train_and_merge.py"}

@hoh you're reading this file, which is in the output of a derivation (the FOD that fetches from github), during the nix eval (because you're creating a string containing the contents of that file during eval). That's what's called IFD, and it isn't allowed in nixpkgs, mainly because of perf issues.

So instead you need to read that file at build time (build time wrt the derivation, which is the runtime of this script). I guess you can do something like this:

```python
with open("${testSrc}/...") as f:
    eval(f.read())
```

But maybe there are better ways as well, I don't have a lot of context here.
Putting the out path of the derivation in the string is fine, because that path is known at eval time (since it only depends on the derivation).
