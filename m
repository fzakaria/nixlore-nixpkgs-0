From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] steelix: fix themes and grammars not being packaged
Date: Wed, 03 Jun 2026 17:30:50 +0000
Message-ID: <524953.r4420994851@nixpkgs.nixlore.dev>
In-Reply-To: <524953@nixpkgs.nixlore.dev>
References: <524953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524953#pullrequestreview-4420994851
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`helix` has been refactored extensively in the past months and now it's basically a wrapper around `helix-unwrapped`. I would suggest to re-package `steelix` by doing something like:


```nix
{
  helix,
  helix-unwrapped
}: let
  helix-unwrapped = helix-unwrapped.overrideAttrs {
    # needed overrides for using the steelix fork
  };
in (helix.override {
  inherit helix-unwrapped;
}).overrideAttrs {
  # other needed overrides
}
```
