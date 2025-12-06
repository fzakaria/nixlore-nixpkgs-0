From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.27.0 -> 4.29.0
Date: Sat, 06 Dec 2025 07:37:51 +0000
Message-ID: <459026.c3619693923@nixpkgs.nixlore.dev>
In-Reply-To: <459026@nixpkgs.nixlore.dev>
References: <459026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459026#issuecomment-3619693923
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm doing it wrong, but I don't have any segfaulting tests… as I said, I have an overlay for all my machines, and running these

```shell
$ nix eval --raw .#nixosConfigurations.powerbox.pkgs.lego.version
4.29.0
$ nix run .#nixosConfigurations.powerbox.pkgs.lego -- --version
lego version 4.29.0 linux/amd64
$ nix build .#nixosConfigurations.powerbox.pkgs.lego.passthru.tests.lego-dns
(Immediately returns 0)
$ nix build .#nixosConfigurations.powerbox.pkgs.lego.passthru.tests.lego-http
(runs 2 minutes of successful tests, then returns 0)
```

Does this run the tests correctly? You can see my overlay at https://github.com/go-acme/lego/issues/2732#issuecomment-3587146713

Edit: Just ran `nix-build -A lego.passthru.tests` against https://github.com/r-ryantm/nixpkgs/tree/auto-update/lego, no segfaults, command returns 0

Log file: [lego.log](https://github.com/user-attachments/files/23980865/lego.log)

Another Edit: Your commit states version 4.20
