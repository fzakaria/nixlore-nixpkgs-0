From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:16:50 +0000
Message-ID: <504804.rc3668511757@nixpkgs.nixlore.dev>
In-Reply-To: <504804.rc3007303512@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.rc3007303512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3668511757
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/natto-py/default.nix b/pkgs/development/python-modules/natto-py/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    hash = "sha256-G7IYv5MNVfsTcTKQIMRAP9apTrMUo9+JnM3OWcV35X8=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = lib.optionals includeMecab [ mecab ];

Done. `propagatedBuildInputs` is gone and `natto/environment.py` is patched instead:

```nix
postPatch = ''
  substituteInPlace natto/environment.py \
    --replace-fail "['mecab', '-D']" "['${lib.getExe' mecab "mecab"}', '-D']" \
    --replace-fail "['mecab-config', '--libs-only-L']" "['${lib.getExe' mecab "mecab-config"}', '--libs-only-L']"
'';
```

Those are the only two places the *library* shells out: `mecab -D` for the system dictionary's charset, `mecab-config --libs-only-L` for libmecab's directory. Both are looked up only after `MECAB_CHARSET`/`MECAB_PATH` are checked, so users can still override.

Verified in an empty environment (`env -i`, no PATH at all):

```
charset = utf8
libpath = /nix/store/...-mecab-0.996/lib/libmecab.so
  日本語 名詞
  の 助詞
  形態素 名詞
  解析 名詞
```
