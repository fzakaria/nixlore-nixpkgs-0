From: "veralvx" <veralvx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] piper-tts: move to python3Packages
Date: Sun, 04 Oct 2026 00:22:44 +0000
Message-ID: <568982.rc4175518136@nixpkgs.nixlore.dev>
In-Reply-To: <568982.rc4174932504@nixpkgs.nixlore.dev>
References: <568982@nixpkgs.nixlore.dev> <568982.rc4174932504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568982#discussion_r4175518136
X-GitHub-Login: veralvx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piper-tts/default.nix b/pkgs/development/python-modules/piper-tts/default.nix
> @@ -0,0 +1,175 @@
> [...]
> +  };
> +
> +  postInstall = ''
> +    ln -s ${espeak-ng'}/share/espeak-ng-data $out/${python.sitePackages}/piper/
> +
> +    # imported as piper.train.vits.monotonic_align.monotonic_align.core,
> +    # see build_monotonic_align.sh
> +    install -Dm755 -t $out/${python.sitePackages}/piper/train/vits/monotonic_align/monotonic_align \

The `rm` removed those build files from the source tree only, so that the next line, `cp -Rv src/piper/train/vits $train/`, wouldn't copy them into `$out` along with the rest of that directory.

That directory is not copied anymore. Only the compiled `core.*.so` is installed with `install -t`, where upstream's `__init__.py` imports it from. Nothing else from `src/` is copied by `postInstall`, so the `rm` is unnecessary.

From my branch, I ran:

```
nix-build -A python3Packages.piper-tts -o ../result-pr
find ../result-pr/lib/python3.14/site-packages/piper/train/vits/monotonic_align \
  -type f -not -path '*__pycache__*'
```

which produced:

```
../result-pr/lib/python3.14/site-packages/piper/train/vits/monotonic_align/monotonic_align/core.cpython-314-x86_64-linux-gnu.so
../result-pr/lib/python3.14/site-packages/piper/train/vits/monotonic_align/__init__.py
../result-pr/lib/python3.14/site-packages/piper/train/vits/monotonic_align/setup.py
```

The build files (`Makefile`, `core.c`, `core.pyx`) are not in `$out`. The `setup.py` that remains in `piper/train/vits/monotonic_align/` is shipped by upstream's wheel, and it was installed before this change, since the `rm` only cleaned the source directory.
