From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Sat, 28 Mar 2026 10:56:16 +0000
Message-ID: <496822.c4147848229@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4147848229
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks rhendric! I can confirm these results. On my old machine, when setting `cpu-baseline=none`,  I get:

```bash
$ python -c "import numpy;print(numpy.lib.introspect.opt_func_info(func_name=\"add\")[\"add\"][\"bbb\"])"
{'current': 'baseline()', 'available': 'X86_V3 X86_V2 baseline()'}
```

@doronbehar given the evidence collected, could you add `-Dcpu-baseline=none` to the `mesonFlags` of `numpy`? I would do so myself, but looking at [the source](https://github.com/NixOS/nixpkgs/blob/fcf3b4f4187de5284f187f9d276513aff9346cad/pkgs/development/python-modules/numpy/2.nix), I would not know where to start.
