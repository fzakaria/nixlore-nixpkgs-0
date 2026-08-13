From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles-unwrapped: 65.4 -> 67.4
Date: Thu, 13 Aug 2026 21:33:21 +0000
Message-ID: <551930.c5286639258@nixpkgs.nixlore.dev>
In-Reply-To: <551930@nixpkgs.nixlore.dev>
References: <551930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551930#issuecomment-5286639258
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This release introduce support for `umu`, I never used it before, so I would appreciate if someone could see if it works as it should.

Not sure if this is an issue with the nix package, but it fails trying to install the default runner:
```
16:21:10 (INFO) Library saved
16:21:10 (INFO) Installing component: [protosoda-11.0-1].
ProtoSoda-11.0-1.tar.gz (100%) ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ (548.0MiB/548.0MiB - 107.2MiB)

16:21:16 (INFO) Renaming [ProtoSoda-11.0-1.tar.gz] to [ProtoSoda-11.0-1.tar.gz].
16:21:25 (ERROR) Extraction failed! Archive ends earlier than expected.
16:21:25 (ERROR) Error while running async job: <bound method UmuInstallDialog.__run_installer of <umu.UmuInstallDialog object at 0x7542d818c9c0 (UmuInstallDialog at 0x6314b47604d0)>>
        Exception: Component extraction failed.

  File "/nix/store/7ab0c768fkbnj3s2i58xfs984ihi0c9r-bottles-unwrapped-66.2/share/bottles/bottles/backend/utils/threading.py", line 73, in __target
    result = self.task_func(*args, **kwargs)
  File "/nix/store/7ab0c768fkbnj3s2i58xfs984ihi0c9r-bottles-unwrapped-66.2/share/bottles/bottles/frontend/windows/umu.py", line 1049, in __run_installer
    executor.run(self.game)
    ~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/7ab0c768fkbnj3s2i58xfs984ihi0c9r-bottles-unwrapped-66.2/share/bottles/bottles/backend/umu/executor.py", line 249, in run
    return self._start(game, self.prepare(game))
                             ~~~~~~~~~~~~^^^^^^
  File "/nix/store/7ab0c768fkbnj3s2i58xfs984ihi0c9r-bottles-unwrapped-66.2/share/bottles/bottles/backend/umu/executor.py", line 158, in prepare
    env=self._environment(game, prefix_only=False),
        ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/7ab0c768fkbnj3s2i58xfs984ihi0c9r-bottles-unwrapped-66.2/share/bottles/bottles/backend/umu/executor.py", line 125, in _environment
    proton = self.proton_resolver(game.proton)
  File "/nix/store/7ab0c768fkbnj3s2i58xfs984ihi0c9r-bottles-unwrapped-66.2/share/bottles/bottles/backend/umu/proton.py", line 120, in resolve_value
    raise ValueError(result.message or "ProtoSoda installation failed")
16:21:25 (INFO) Library saved
16:22:05 (INFO) Installing component: [soda-11.0-5].
soda-11.0-5-x86_64.tar.xz (100%) ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ (147.4MiB/147.4MiB - 99.7MiB)

16:22:07 (INFO) Renaming [soda-11.0-5-x86_64.tar.xz] to [soda-11.0-5-x86_64.tar.xz].
16:22:13 (INFO) Runners found:
         - soda-11.0-5
         - soda-11.0-4
         - Proton-CachyOS Latest
         - DW-Proton Latest
         - Proton-EM Latest
         - Proton-GE Latest
         - proton-cachyos
         - sys-wine-10.0

16:22:13 (INFO) Component installed: runner soda-11.0-5
16:22:37 (INFO) Installing component: [protosoda-11.0-1].
ProtoSoda-11.0-1.tar.gz (100%) ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ (548.0MiB/548.0MiB - 105.2MiB)

16:22:42 (INFO) Renaming [ProtoSoda-11.0-1.tar.gz] to [ProtoSoda-11.0-1.tar.gz].
16:22:51 (ERROR) Extraction failed! Archive ends earlier than expected.
16:22:51 (ERROR) Component installation failed
16:22:51 (ERROR) Component installation failed
16:22:57 (INFO) Installing component: [protosoda-11.0-1].
ProtoSoda-11.0-1.tar.gz (100%) ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ (548.0MiB/548.0MiB - 97.0MiB)
```
I've manually downloaded it and extracted there as well, but Bottles still tries to download/extract it.
