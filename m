From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: python2 setuptools sdist
Date: Mon, 09 Feb 2026 19:58:06 +0000
Message-ID: <482275.c3873529919@nixpkgs.nixlore.dev>
In-Reply-To: <482275@nixpkgs.nixlore.dev>
References: <482275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482275#issuecomment-3873529919
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like resholve is not actually a build-time dependency of xdg-utils itself, instead there are some nix functions that it calls, namely [phraseSolution](https://github.com/NixOS/nixpkgs/blob/23d72dabcb3b12469f57b37170fcbc1789bd7457/pkgs/development/misc/resholve/resholve-utils.nix#L183). If we replace that function then we would no longer have a dependency here.
