From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: re-enable yjit, and fix, on cross
Date: Mon, 17 Nov 2025 17:31:19 +0000
Message-ID: <461684.c3543074668@nixpkgs.nixlore.dev>
In-Reply-To: <461684@nixpkgs.nixlore.dev>
References: <461684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461684#issuecomment-3543074668
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following force-push'd changes:

```
 $ git checkout -B nixos-unstable NixOS/nixos-unstable

 $ nix-instantiate --attr ruby_3_3
/nix/store/maym3jairjj8mybhf06vfks8ak2mchh3-ruby-3.3.10.drv

 $ git checkout fix/ruby-cross-ynojit-lets-yjit 

~/tmp/nixpkgs/nixos-unstable $ nix-instantiate --attr ruby_3_3
/nix/store/maym3jairjj8mybhf06vfks8ak2mchh3-ruby-3.3.10.drv
```

And it still cross-compiles.

```
~/tmp/nixpkgs/nixos-unstable $ nix-build --attr pkgsCross.aarch64-multiplatform.ruby_3_3
/nix/store/57v2sv3lx61y3rd59bnyl5g99rdff9n3-ruby-aarch64-unknown-linux-gnu-3.3.10
```
