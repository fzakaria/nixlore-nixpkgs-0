From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qemu-qmp: init at 0.0.3
Date: Wed, 27 Aug 2025 17:16:57 +0000
Message-ID: <437531.c3229064853@nixpkgs.nixlore.dev>
In-Reply-To: <437531@nixpkgs.nixlore.dev>
References: <437531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437531#issuecomment-3229064853
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient I think that your issue could be that you are starting the qemu instance in a different directory than you are running the test.

below is my setup. all from the same directory, 

### setup the few scripts:

```
nixpkgs on  add-qemu-qmp:master [?⇡] via 🐍
❯ cat new-shell.nix 
{ pkgs ? import ./. {} }:

pkgs.mkShell {
  buildInputs = [
    pkgs.python3
    pkgs.python3Packages.qemu-qmp
  ];
}
```
```
nixpkgs on  add-qemu-qmp:master [?⇡] via 🐍
❯ cat example.py
import asyncio
from qemu.qmp import QMPClient

async def main():
    qmp = QMPClient('vm-tmp')
    await qmp.connect('qmp.sock')

    res = await qmp.execute('query-status')
    print(f"VM status: {res['status']}")

    await qmp.disconnect()

asyncio.run(main())
```

### launch qemu instance 

```
nixpkgs on  add-qemu-qmp:master [?⇡] via 🐍 
✦ ❯ nix-shell -p qemu_kvm
Agent pid 376796

nixpkgs on  add-qemu-qmp:master [?⇡] via 🐍 via ❄️  impure (shell) 
❯ qemu-system-x86_64 -qmp unix:qmp.sock,server,nowait -name vm-tmp
```

### start the qmp test in a new terminal but same dir (just avoiding inception of nix-shell in nix-shell :) )
```
nixpkgs on  add-qemu-qmp:master [?⇡] via 🐍 took 13s 
❯ nix-shell new-shell.nix 
Agent pid 359729
```

```
nixpkgs on  add-qemu-qmp:master [?⇡] via 🐍 v3.13.6 via ❄️  impure (nix-shell) 
❯ python3 example.py 
VM status: running
```

### validate that the sock is actually present in the dir.
```
nixpkgs on  add-qemu-qmp:master [?⇡] via 🐍 v3.13.6 via ❄️  impure (nix-shell) 
❯ ls -l qmp.sock 
srwxr-xr-x - brian 27 Aug 21:01 qmp.sock
```

and the sock will disappear when you kill the qemu instance.
