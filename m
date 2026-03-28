From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Sat, 28 Mar 2026 09:21:51 +0000
Message-ID: <496822.c4147699172@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4147699172
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken a look at this and I think `cpu-baseline=none` is the right thing. I'm testing this overlay:

```
{
  numpy = pyPrev.numpy.overrideAttrs (old: {
    mesonFlags = old.mesonFlags or [ ] ++ [ "-Dcpu-baseline=none" ];
  });
}
```

and using this to check the behavior of the resulting package:

```
nix-shell -p 'python3.withPackages(p:[p.numpy])' --command 'python -c "import numpy;print(numpy.lib.introspect.opt_func_info(func_name=\"add\")[\"add\"][\"bbb\"])"'
```

For me, with standard Nixpkgs, the output is:

```
{'current': 'AVX2', 'available': 'AVX2 baseline(SSE SSE2 SSE3)'}
```

But with the `cpu-baseline=none` overlay, I get:

```
{'current': 'AVX2', 'available': 'AVX2 SSE2 baseline()'}
```

Which suggests that the dynamic goodies are compiled in for me but the baseline should not be assuming anything for you.
