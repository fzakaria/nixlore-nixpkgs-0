From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: `whence -S` resolve `/run/current-system` as a symlink to `/nix`
Date: Thu, 29 Oct 2026 18:14:44 +0000
Message-ID: <580497.c6504745386@nixpkgs.nixlore.dev>
In-Reply-To: <580497@nixpkgs.nixlore.dev>
References: <580497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580497#issuecomment-6504745386
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can repro in a CachyOS vm, not a NixOS bug.

```sh
sudo mkdir -p /test/random/test/bin
sudo mkdir -p /random/current-system
sudo touch /test/random/test/bin/aexe
sudo chmod +x /test/random/test/bin/aexe
sudo ln -s /test/random/test /random/current-system/
PATH=/random/current-system/test/bin:$PATH

> whence -S aexe
/random/current-system/test/bin/aexe -> /test/random/test

> whence -s aexe
/random/current-systen/test/bin/aexe -> /test/random/test/bin/aexe

```
