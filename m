From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.symbolic: fix build by adding system libs
Date: Fri, 06 Nov 2026 18:27:56 +0000
Message-ID: <584111.r5805005549@nixpkgs.nixlore.dev>
In-Reply-To: <584111@nixpkgs.nixlore.dev>
References: <584111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584111#pullrequestreview-5805005549
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds
- [x] runs post-build 
```fish
> nom build --impure -E '(import ./. {}).python3.withPackages (p: [p.symbolic])'
> result/bin/python -c 'import symbolic; print(symbolic)'
```
- [x] ldd shows zstd (`ldd result/lib/python3.14/site-packages/symbolic/_lowlevel__lib.so`)

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
