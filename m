From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: Strips SSH_AUTH_SOCK from the environment passed to SSH
Date: Mon, 02 Mar 2026 11:21:53 +0000
Message-ID: <495798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495798
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Recently, I have been observing that I have to re-enter my SSH password when running `nixos-rebuild switch --tartegt-host ...`. Did anybody else observe this problem?

For example,

```console
$ nixos-rebuild switch --no-reexec --flake .#system-derivation-of-target-host --target-host root@target-host
...
Enter passphrase for key '/home/dominik/.ssh/id_ed25519':
```

But running

```console
$ ssh root@target-host
```

just like so, directly enters the root shell on the target host, as expected (i.e., the key _is_ cached).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495798
