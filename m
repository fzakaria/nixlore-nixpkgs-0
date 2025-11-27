From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: replace remarshal with yj where possible
Date: Thu, 27 Nov 2025 23:24:06 +0000
Message-ID: <464514.c3587484092@nixpkgs.nixlore.dev>
In-Reply-To: <464514@nixpkgs.nixlore.dev>
References: <464514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464514#issuecomment-3587484092
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once nice thing about `yj` is that it handles multi-line literal block scalars for YAML output, e.g.:

```sh
$ nix-shell -p yj
this path will be fetched (1.04 MiB download, 2.99 MiB unpacked):
  /nix/store/51az7krv278y9hhi3jbj4y9zvicv5y57-yj-5.1.0
copying path '/nix/store/51az7krv278y9hhi3jbj4y9zvicv5y57-yj-5.1.0' from 'https://cache.nixos.org'...

~ via ❄️  impure (shell)
at 12:14:24 bash  ➜ cat | yj -r
[
  {
    "config": {
      "raw.qemu.conf": "[memory]\nmaxmem = \"10240M\""
    }
  }
]
- config:
    raw.qemu.conf: |-
      [memory]
      maxmem = "10240M"
```

Support for this has also recently been [added](https://github.com/remarshal-project/remarshal/pull/59) in version 1.1.0 of `remarshal`, but that's not helping me trying to generate the above output via the older remarshal version used for JSON to YAML conversion in `formats.nix`. :/

Only question I have is should we be concerned that the `yj` project seems to be inactive? Perhaps it's more or less feature complete and free of serious issues for our purposes though?
