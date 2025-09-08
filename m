From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: copy signatures into container
Date: Mon, 08 Sep 2025 14:05:21 +0000
Message-ID: <427694.c3266495027@nixpkgs.nixlore.dev>
In-Reply-To: <427694@nixpkgs.nixlore.dev>
References: <427694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427694#issuecomment-3266495027
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @h0nIg it would help to provide some informative PR headmatter here. In particular, what tests could I run before / after to see the impact of these changes?

@philiptaron 

```
$ docker run -ti nixos/nix
bash-5.2# nix --extra-experimental-features nix-command store verify --all
path '/nix/store/16hvpw4b3r05girazh4rnwbw0jgjkb4l-xgcc-14.3.0-libgcc' is untrusted
path '/nix/store/4j6p91af1bfgnn31agg1c9ijr0kyg6gi-gcc-14.3.0-libgcc' is untrusted
path '/nix/store/8icpg7vrz95c6ap3mznmlmg7h0l2av1w-zlib-1.3.1' is untrusted
path '/nix/store/070s6fml7n4g0c2n32bzydc06955b6ab-expat-2.7.1' is untrusted
path '/nix/store/n62mgg237zbs6hr3v712qqpl5h15ahqr-util-linux-minimal-2.41.1-login' is untrusted
path '/nix/store/zna0mpqyk39znl5a5sa1znqjqb0qnrx4-util-linux-minimal-2.41.1-swap' is untrusted
.......
```

with the change: if the signature was present on the builder, it will get copied into the image
