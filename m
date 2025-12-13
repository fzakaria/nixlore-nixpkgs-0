From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Sat, 13 Dec 2025 18:10:29 +0000
Message-ID: <464475.c3649677071@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3649677071
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#470504 is definitely the better fix.

I'm not an authority on this, but I assume we don't consider the `SSL_CERT_FILE` attr to be public API, so moving it into `env` shouldn't break any public API.

If you want to be extra safe, it could be mentioned in 26.05 release notes, and in the 25.11 backport it could be implemented as:
```nix
env.SSL_CERT_FILE = finalAttrs.SSL_CERT_FILE;
```

Or use my workaround. But either of those is probably overkill.
