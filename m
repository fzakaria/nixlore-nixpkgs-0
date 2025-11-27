From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: replace remarshal with yj where possible
Date: Thu, 27 Nov 2025 23:32:11 +0000
Message-ID: <464514.c3587494978@nixpkgs.nixlore.dev>
In-Reply-To: <464514@nixpkgs.nixlore.dev>
References: <464514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464514#issuecomment-3587494978
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are a couple of my attempts to achieve the same with the current `remarshal`. The output is the same as what I get from the nix -> json -> yaml conversion that `virtualisation/incus.nix` is doing.

```sh
~
at 12:25:16 bash  ➜ nix-shell -p remarshal_0_17

~ via ❄️  impure (shell)
at 12:27:16 bash  ➜ remarshal -if json -of yaml
[
  {
    "config": {
      "raw.qemu.conf": "[memory]\nmaxmem = \"10240M\""
    }
  }
]
- config:
    raw.qemu.conf: '[memory]

      maxmem = "10240M"'

~ via ❄️  impure (shell)
at 12:27:44 bash  ➜ remarshal -if json -of yaml
[
  {
    "config": {
      "raw.qemu.conf": "|\n[memory]\nmaxmem = \"10240M\""
    }
  }
]
- config:
    raw.qemu.conf: '|

      [memory]

      maxmem = "10240M"'
```
