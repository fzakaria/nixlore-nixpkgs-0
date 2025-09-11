From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.click: 8.1.8 -> 8.2.1
Date: Thu, 11 Sep 2025 22:55:11 +0000
Message-ID: <425929.c3282881552@nixpkgs.nixlore.dev>
In-Reply-To: <425929@nixpkgs.nixlore.dev>
References: <425929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425929#issuecomment-3282881552
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lack of click update breaks pynitrokey which updated click in https://github.com/Nitrokey/pynitrokey/commit/0c2c04070d70dee0b5afd105a0ed8db05ecfe0be:
```
Traceback (most recent call last):
  File "/nix/store/lckzgm3zcakb8cn59bhkm8gqc4c0klw5-python3.13-pynitrokey-0.10.0/bin/.nitropy-wrapped", line 6, in <module>
    from pynitrokey.cli import main
  File "/nix/store/lckzgm3zcakb8cn59bhkm8gqc4c0klw5-python3.13-pynitrokey-0.10.0/lib/python3.13/site-packages/pynitrokey/cli/__init__.py", line 18, in <module>
    from pynitrokey.cli.nethsm import nethsm
  File "/nix/store/lckzgm3zcakb8cn59bhkm8gqc4c0klw5-python3.13-pynitrokey-0.10.0/lib/python3.13/site-packages/pynitrokey/cli/nethsm.py", line 30, in <module>
    def make_enum_type(enum_cls: EnumMeta) -> click.Choice[Enum]:
                                              ~~~~~~~~~~~~^^^^^^
TypeError: type 'Choice' is not subscriptable
```
We should either update click or revert 34f9c7ae4fe62935c8480b30ea899d0aee27738b.
cc @panicgh

EDIT: Oops, how did I overlook the issue linked right above this? Sorry!
