From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: avoid redundant bothHave closure and opt.options
Date: Tue, 03 Nov 2026 15:52:30 +0000
Message-ID: <582387.c6608521705@nixpkgs.nixlore.dev>
In-Reply-To: <582387@nixpkgs.nixlore.dev>
References: <582387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582387#issuecomment-6608521705
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> functions like `applyModuleArgs` that we can't write performantly

As a maintainer of both projects I wouldn't mind a primop like `builtins.callPerAttr f a fContextStr` that behaves like that, and which could do some serious short-circuiting.
The *right* answer is to never use strict lambdas as modules in the first place, not even just for this reason, but that ship might have sailed.
Or has it... We could just [extend function reflection](https://github.com/NixOS/nix/issues/10350), and short-circuit into a completely regular simple call when the module is not a strict function but a simple lazy lambda like `sys: { }`.
This would then also solve the shadowing issue when nesting:
```nix
sys: {
  config.grub.enable = !sys.config.systemd-boot.enable;
  config.specialisations.foo.config =
    foo: {
      config.bar = foo.config.qux * sys.config.qux;
      # referencing both systems would have required a `let` dance
      # as `config` collides with `config`.
    };
}
```
and frankly the above looks more intuitive anyway.
