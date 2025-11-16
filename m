From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.slugger: Cannot use on macOS
Date: Sun, 16 Nov 2025 01:06:43 +0000
Message-ID: <462046.c3537247468@nixpkgs.nixlore.dev>
In-Reply-To: <462046@nixpkgs.nixlore.dev>
References: <462046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462046#issuecomment-3537247468
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it out. I had an old home-brew version on my Mac. `text-icu` has a cabal flag that defaults to true that makes it pick up `homebrew` paths for icu:

```cabal
flag homebrew
  Description: Assume homebrew on macOS. Automatically add /usr/local/opt/ and /opt/homebrew/opt/ paths to extra-lib-dirs and include-dirs.
  Default:     True
  Manual:      True
```

I fixed this by deleting homebrew.

I'll try to fix this by passing homebrew=false when building via nixpkgs.
