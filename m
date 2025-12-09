From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: 1.19.0 -> 1.19.1
Date: Tue, 09 Dec 2025 09:22:07 +0000
Message-ID: <465698.c3631194926@nixpkgs.nixlore.dev>
In-Reply-To: <465698@nixpkgs.nixlore.dev>
References: <465698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465698#issuecomment-3631194926
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi it is broken on `staging` at the moment (noticed while building another package that depends on it):
```
error: hash mismatch in fixed-output derivation '/nix/store/fl97ws5w97rzirihf6bcqcc8q0hswqcr-source.drv':
        likely URL: https://github.com/openucx/ucx/archive/refs/tags/v1.19.1.tar.gz
         specified: sha256-goANgYuMO1yColKOrqoBOj+yh68OSW7O8Ppng/pd4b0=
            got:    sha256-54yLejOFdCa2KYstZuo+hZ5lSQR8WTZMa7lS0prc5NY=
```
Looking at this PR create time (`2025-11-27T18:41:04Z`) seems like they moved tag:
https://github.com/openucx/ucx/commits/v1.19.1/
because of: https://github.com/openucx/ucx/pull/11039
Now `v1.19.1` points to: https://github.com/openucx/ucx/commit/7009d7a19b1c2464224a3fe117a4155fb29298f5 (from `2025-12-07T15:25:26.00Z`)
