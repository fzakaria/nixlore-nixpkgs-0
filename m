From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NVIDIA version 570.181
Date: Fri, 05 Sep 2025 01:22:41 +0000
Message-ID: <440006.c3256750565@nixpkgs.nixlore.dev>
In-Reply-To: <440006@nixpkgs.nixlore.dev>
References: <440006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440006#issuecomment-3256750565
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to replicate this error to no avail; it downloads fine for me. I built 'curl' against the version of nixpkgs in your flake.lock.

@S0AndS0 
>  If there be an easy way to override this one package, then I'll be happy to test any ideas.

Since you were able to download the file on another system, you could transfer it to your Nix system and inject the source directly using an overlay. I tested this on my own setup, with the downloaded file being named `gpu.run`. It resolves the symptoms, but doesn't address the root cause.

``` nix
  (final: prev: {
    linuxPackages = prev.linuxPackages.extend (final: prev: {
      nvidia_x11_production = prev.nvidia_x11_production.overrideAttrs ({
        src = ./gpu.run;
      });
    });
  })
```
