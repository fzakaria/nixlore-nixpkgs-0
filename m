From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.dedupe: init at 3.0.3
Date: Wed, 22 Oct 2025 15:26:38 +0000
Message-ID: <453792.c3433006395@nixpkgs.nixlore.dev>
In-Reply-To: <453792@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792#issuecomment-3433006395
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Smoke test for @natsukium (and other reviewers):
```sh
nix-shell --pure \
--include nixpkgs=https://github.com/daniel-fahey/nixpkgs/archive/init-dedupe.tar.gz \
--packages python313Packages.dedupe \
--run "python -c \"from dedupe import variables; print(variables.String('name').comparator('dan fahey', 'daniel fahey'))\""
```
should return `1.9047619104385376` with exit code 0.
