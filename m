From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Thu, 26 Mar 2026 10:01:39 +0000
Message-ID: <496822.c4133242705@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4133242705
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I put this into my `configuration.nix`:

```nix
  # Fix numpy CPU support for home assistant.
  nixpkgs.overlays = [
    (final: prev: {
      python3 = prev.python3.override {
        packageOverrides = pyFinal: pyPrev: {
          numpy = pyPrev.numpy.overrideAttrs (old: {
            # Optional: NumPy's Meson options (example)
            mesonFlags = (old.mesonFlags or []) ++ [
              "-Dcpu-baseline=native"
              "-Dcpu-dispatch=none"
            ];
          });
        };
      };
    })
  ];
```

But I am not sure if it works, because home assistant still crashes with SIGILL. And I am not sure if numpy is even being rebuilt, at least there was nothing in the build logs of `nixos-rebuild test`.
