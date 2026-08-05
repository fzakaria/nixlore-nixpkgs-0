From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Wed, 05 Aug 2026 08:46:14 +0000
Message-ID: <471079.c5189620588@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#issuecomment-5189620588
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's unclear to me how to add R packages easily and there's no equivalent way to do something like `nix shell --impure --expr 'with import <nixpkgs> {}; python3.withPackages(ps: with ps; [ requests jupyter ])'`

Well, it's a little long to fit into one line, but:
```shell
nix shell --impure --expr 'with import ./. {}; [ (jupyter.override {
  definitions.r = (r-ark-kernel.override {
    ark = ark.override {
      R = rWrapper.override { packages = [rPackages.ggplot2]; };
    };
  }).definition;
  }) ]' -c jupyter-console
```
