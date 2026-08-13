From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.fallo: init at 2.3.0-1
Date: Thu, 13 Aug 2026 21:01:30 +0000
Message-ID: <552413.c5286344599@nixpkgs.nixlore.dev>
In-Reply-To: <552413@nixpkgs.nixlore.dev>
References: <552413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552413#issuecomment-5286344599
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build:

```
[2](https://github.com/mrcjkb/nixpkgs-review-gha/actions/runs/31741655907/job/94586305949#step:6:804)
  error: hash mismatch in fixed-output derivation '/nix/store/v4vjjrjxqw9x1bmjcrww3i1f5g5i5m1z-fallo-2.3.0-1.rockspec.drv':
           specified: sha256-mAWQvVMeDGglygaUQ81UL8KRnAWsxHEhW6UvZ03rvZI=
              got:    sha256-LoLjr/PUOY20ccmnULgT71qDIFHlHEWZy8ALg2B5TUc=
```

This is because the fallo rockspec was recently force-uploaded without incrementing the specrev.
It appears that luarocks will occasionally serves the old rockspec (I guess this is a temporary caching issue).
`sha256-mAWQvVMeDGglygaUQ81UL8KRnAWsxHEhW6UvZ03rvZI=` is the correct hash for the current rockspec.
