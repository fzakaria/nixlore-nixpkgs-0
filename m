From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix 1.98.0 build on darwin
Date: Thu, 27 Aug 2026 14:52:41 +0000
Message-ID: <556949.r5042232317@nixpkgs.nixlore.dev>
In-Reply-To: <556949@nixpkgs.nixlore.dev>
References: <556949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556949#pullrequestreview-5042232317
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

thank you! i'm not super familiar with the mechanics of what's involved here, but from what i understand of the problem, this looks fairly reasonable.

i ran some test builds with this rebased on ece38ea5b4095f9161940e39d93bc850d9e1a86f (for practicality; i don't want to build up from stdenv) both inside and outside of nix, and that at least convinces me that this produces a correct rustc :3
```console
$ nix-build -A rustc-unwrapped -A cargo -A fd -A ripgrep -A rustfmt -A clippy --system aarch64-darwin
/nix/store/088rl54b62h003gd4hjmmsrvh2f1sb49-rustc-1.98.0
/nix/store/ng1xvxshfifxpy289gx7la2xj746fyx4-cargo-1.98.0
/nix/store/6j38icbxgvfgarhhakk7xyavi4y66mqq-fd-10.4.2
/nix/store/mmfxp9dfyv6drdh4xinpry7c9p8ixjpk-ripgrep-15.2.0
/nix/store/5lx4l1v6sj4v9bp513x74j5m82xb1l31-rustfmt-1.98.0
/nix/store/wr647rjdg8ianl0fhx10m27d35njbra3-clippy-1.98.0
```

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
