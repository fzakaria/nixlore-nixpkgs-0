From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Thu, 03 Sep 2026 08:59:06 +0000
Message-ID: <555141.c5523244361@nixpkgs.nixlore.dev>
In-Reply-To: <555141@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#issuecomment-5523244361
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: The option `nodes.machine.system.services.opengist.settings' does not exist. Definition values:
       - In `/nix/store/7d81dnz6qc9jxahfnbm8cmkjd4gp8hm1-source/nixos/tests/opengist.nix':
           {
             opengist-home = "/tmp/test";
           }

       Did you mean `nodes.machine.system.services.opengist.services', `nodes.machine.system.services.opengist.warnings' or `nodes.machine.system.services.opengist.assertions'?
```

How to I set the options in the nixosTest ?

I have :

```nix
  nodes.machine = { pkgs, ... }: {
    system.services."opengist" = {
      imports = [ pkgs.opengist.services.default ];
      settings = {
        opengist-home = "/tmp/test";
      };
    };
  };
```
