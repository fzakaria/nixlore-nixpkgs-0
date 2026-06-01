From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/ssh: unable to use libykcs11.so or opensc-pkcs11.so since NixOS 26.05
Date: Mon, 01 Jun 2026 06:16:14 +0000
Message-ID: <526515.c4590027005@nixpkgs.nixlore.dev>
In-Reply-To: <526515@nixpkgs.nixlore.dev>
References: <526515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526515#issuecomment-4590027005
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @erdnaxe,

do you have the environment variable `SSH_ASKPASS` set? Something like this, then try your ssh command again:
```
export SSH_ASKPASS=$(nix-build '<nixpkgs>' -A lxqt.lxqt-openssh-askpass --no-out-link)/bin/lxqt-openssh-askpass
export SSH_ASKPASS_REQUIRE=force
```
