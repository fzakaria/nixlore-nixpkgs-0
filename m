From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hydra
Date: Sat, 03 Jan 2026 12:06:50 +0000
Message-ID: <476278.c3707009778@nixpkgs.nixlore.dev>
In-Reply-To: <476278@nixpkgs.nixlore.dev>
References: <476278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476278#issuecomment-3707009778
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could build `hydra` and `nixosTests.hydra` on 21d06af33cc5fd830324c0d26099fcc4807656c9, I don't think it's libpqxx related.

GCC 15 broke many builds (https://github.com/NixOS/nixpkgs/issues/475479), but that usually causes build time failures and not test failures.

I'll start a git bisect.
Edit:
I hit the staging-next merge, it contains gcc: 14 -> 15 commit, no libpqxx.
```bash
git bisect good 8d1511672e79accad63324d1a653a8998a8ebf20
git bisect bad 596f58fc1ce780c604943cf85fdd570d1134fa2f
```
