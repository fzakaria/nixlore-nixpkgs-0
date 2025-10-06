From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql_17 (without sandbox)
Date: Mon, 06 Oct 2025 07:35:40 +0000
Message-ID: <448752.c3370296636@nixpkgs.nixlore.dev>
In-Reply-To: <448752@nixpkgs.nixlore.dev>
References: <448752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448752#issuecomment-3370296636
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/3db5b2eb-0710-4a60-9b02-89d8808cc825

looks like depending on the nix version, you get a different output
```
$ docker run -ti nixos/nix:2.30.3
bash-5.2# nix build "nixpkgs#postgresql_17" --rebuild --extra-experimental-features nix-command --extra-experimental-features flakes
[45.3 MiB DL] unpacking 'github:NixOS/nixpkgs/d7f52a7a640bc54c7bb414cca603835bf8dd4b10' into the Git cache
error: derivation '/nix/store/ggdg2kxcv7rzj7k5z4gikb8qaj5l00l6-postgresql-17.6.drv' may not be deterministic: output '/nix/store/msjxcqa4x2f52dyq10rbrbw6k0m0hi90-postgresql-17.6-lib' differs
```
