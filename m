From: "Tenshock" <Tenshock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: shutdown hook fails with exit status 1 because /bin/sh is unavailable
Date: Fri, 20 Nov 2026 11:05:25 +0000
Message-ID: <587307.c7037932273@nixpkgs.nixlore.dev>
In-Reply-To: <587307@nixpkgs.nixlore.dev>
References: <587307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587307#issuecomment-7037932273
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as fixed upstream. [fwupd 2.1.10](https://github.com/fwupd/fwupd/releases/tag/2.1.10) removed the delayed-activation shutdown hook, so there is no `fwupd.shutdown` shebang to patch.
>This release fixes the following bugs:
>- [...]
>- Remove now-unused delayed activation shutdown

The NixOS system build passed with `services.fwupd.enable = true` after removing the local workaround.
