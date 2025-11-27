From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/formats.nix JSON to YAML conversion seems unable to produce literal block scalar values
Date: Thu, 27 Nov 2025 23:58:53 +0000
Message-ID: <465776.c3587531459@nixpkgs.nixlore.dev>
In-Reply-To: <465776@nixpkgs.nixlore.dev>
References: <465776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465776#issuecomment-3587531459
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even `remarshal_0_17` seems to be capable of generating literal block scalar values via  `--yaml-style "|"` . I guess `formats.nix` would just need to pass that option.

```sh
~ via ❄️  impure (shell)
at 12:52:02 bash  ➜ remarshal -if json -of yaml --yaml-style "|"
[
  {
    "config": {
      "raw.qemu.conf": "[memory]\nmaxmem = \"10240M\""
    }
  }
]
- "config":
    "raw.qemu.conf": |-
      [memory]
      maxmem = "10240M"

~ via ❄️  impure (shell)
at 12:53:07 bash  ➜ remarshal -if json -of yaml --yaml-style "|"
[
  {
    "config": {
      "raw.qemu.conf": "[memory]\nmaxmem = \"10240M\"\n"
    }
  }
]
- "config":
    "raw.qemu.conf": |
      [memory]
      maxmem = "10240M"

```
