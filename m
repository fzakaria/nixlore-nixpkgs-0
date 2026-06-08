From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/ssh: unable to use libykcs11.so or opensc-pkcs11.so since NixOS 26.05
Date: Mon, 08 Jun 2026 21:45:47 +0000
Message-ID: <526515.c4653826551@nixpkgs.nixlore.dev>
In-Reply-To: <526515@nixpkgs.nixlore.dev>
References: <526515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526515#issuecomment-4653826551
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found something to investigate:

- `ssh-add -s $(readlink -f /nix/store/ak8bafnmvadbfc4k2i2v08bfx6p1p0r5-opensc-0.27.1/lib/opensc-pkcs11.so)` opens a window "`Enter passphrase for PKCS#11:`", and then I get the following error: `Could not add card "/nix/store/ak8bafnmvadbfc4k2i2v08bfx6p1p0r5-opensc-0.27.1/lib/opensc-pkcs11.so": agent refused operation`. I can repeat indefinitely this operation, and it does not decrease the PIN tries remaining of my hardware token.
- Killing `ssh-agent`, then running the commands from michaeladler (to manually run the ssh-agent) removes the error message, and I get: `Card added: /nix/store/ak8bafnmvadbfc4k2i2v08bfx6p1p0r5-opensc-0.27.1/lib/opensc-pkcs11.so` (then SSH works).

Before killing the ssh-agent, `ps aux` show that it is running with the following arguments:
```
ssh-agent -a /run/user/1000/ssh-agent -P /nix/store/ak8bafnmvadbfc4k2i2v08bfx6p1p0r5-opensc-0.27.1/lib/opensc-pkcs11.so
```
which is the same arguments as the command given by michaeladler... strange
