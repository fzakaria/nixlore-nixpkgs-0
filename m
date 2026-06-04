From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rns: workaround to add missing `lxmf` dependency
Date: Thu, 04 Jun 2026 19:14:13 +0000
Message-ID: <527964.c4625325702@nixpkgs.nixlore.dev>
In-Reply-To: <527964@nixpkgs.nixlore.dev>
References: <527964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527964#issuecomment-4625325702
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see, you can easily fix that by putting `rns` in lxmf's `buildInputs` rather than `dependencies`. Note that all other packages that depend on lxmf also explicitly depend on rns.

Here's the result:
```
       > Executing versionCheckPhase
       > Did not find version 1.0.1 in the output of the command /nix/store/2licb9yvmjqhyg5ban32a6s0z0nfbr7z-python3.13-lxmf-1.0.1/bin/lxmd --version
       > Traceback (most recent call last):
       >   File "{{storeDir}}/bin/.lxmd-wrapped", line 6, in <module>
       >     from LXMF.Utilities.lxmd import main
       >   File "{{storeDir}}/lib/python3.13/site-packages/LXMF/__init__.py", line 3, in <module>
       >     from .LXMessage import LXMessage
       >   File "{{storeDir}}/lib/python3.13/site-packages/LXMF/LXMessage.py", line 1, in <module>
       >     import RNS
       > ModuleNotFoundError: No module named 'RNS'
```
> Although I don't use `rns`, I'd like to help: Maybe the model `optiland` uses will work for you?

Why not, I am open to change this PR and use the best way to fix this issue knowing all the constraints we have at hand (unable to fix it upstream).

> This is incorrect, see above.

Ok, please forgive the typo, this is indeed the **Interface Auto Discovery** (`discover_interface = Yes`) feature that I was referring to. That feature is enabled by **not** default in the configuration file, therefore `rnsd` cannot be started as-is in `nixpkgs` when that option is enabled, the whole reason of this PR.

> This has the same effect as setting dontUsePythonCatchConflicts.

Thanks, I will also check this thing out, I was not aware of this attribute.

---

Thank you all for your feedback. To be honest, I am a bit confused now (:face_with_diagonal_mouth:) on what is the best way to fix this.
