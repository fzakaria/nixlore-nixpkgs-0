From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:16:52 +0000
Message-ID: <504804.rc3668512019@nixpkgs.nixlore.dev>
In-Reply-To: <504804.rc3007303775@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.rc3007303775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3668512019
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/natto-py/default.nix b/pkgs/development/python-modules/natto-py/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  dependencies = [
> +    cffi
> +  ];
> +
> +  nativeCheckInputs = [
> +    unittestCheckHook
> +    mecab

I've left this one in place — declining unless you feel strongly, because the *test suite* needs mecab on PATH independently of the library.

`tests/__init__.py` hard-fails without it, and the tests shell out to a bare `mecab` in five places that the library patch doesn't touch:

```
tests/__init__.py:38:        res = Popen(['mecab', '-v'], stdout=PIPE).communicate()
tests/test_environment.py:29:  res = Popen(['mecab', '-D'], stdout=PIPE).communicate()
tests/test_environment.py:60:  res = Popen(['mecab-config', '--libs-only-L'], ...
tests/test_mecab.py:45:        cmd = ['mecab', '-P']
tests/test_mecab.py:67:        cmd = ['mecab']
```

`tests/__init__.py` also refuses to run unless `MECAB_PATH` and `MECAB_CHARSET` are set, so `preCheck` still exports them. Patching all five test call sites seemed more fragile than keeping mecab as a check-only input, so I kept it with a comment explaining why. Happy to patch the tests too if you'd rather.
