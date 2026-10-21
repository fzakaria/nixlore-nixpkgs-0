From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.gcc: fix `fetchurl` hash
Date: Wed, 21 Oct 2026 08:44:09 +0000
Message-ID: <576623.r5597107376@nixpkgs.nixlore.dev>
In-Reply-To: <576623@nixpkgs.nixlore.dev>
References: <576623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576623#pullrequestreview-5597107376
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I also ran on that issue! Reproducible with:
```nix
nix-build -E 'let pkgs = import ./. {}; in
  (pkgs.fetchurl {
      name = "regular-libdir-includedir.patch";
      url = "https://inbox.sourceware.org/gcc-patches/20250717174911.1536129-1-git@JohnEricson.me/raw";
      hash = "sha256-Cn7rvg1FI7H/26GzSe4pv5VW/gvwbwGqivAqEeawkwk=";
      # hash = "sha256-unPDAwW0F6ZSjSNLRiO3zcTHPKZKflK+2Yu8SYX1e8Q=";
  })' -v  --check
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
