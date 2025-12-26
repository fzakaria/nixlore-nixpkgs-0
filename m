From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boxfort: 0.1.4 -> 0.1.5; criterion: 2.4.2 -> 2.4.3
Date: Fri, 26 Dec 2025 13:32:02 +0000
Message-ID: <455711.c3692876632@nixpkgs.nixlore.dev>
In-Reply-To: <455711@nixpkgs.nixlore.dev>
References: <455711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455711#issuecomment-3692876632
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 not sure why `openroad` is getting rebuild, i guess i'll have to investigate (they seem to be using gtest?)

```
$ nix why-depends $(nix-build -A openroad) $(nix-build -A criterion)
'/nix/store/4hncy949kxh4dy429hr8x2c5bq54lanb-openroad-2.0-unstable-2025-03-01' does not depend on '/nix/store/wi48yi97vpbzwyk67z66s68m73hb6avy-criterion-2.4.2'
$ nix why-depends $(nix-build -A openroad) $(nix-build -A boxfort)
'/nix/store/4hncy949kxh4dy429hr8x2c5bq54lanb-openroad-2.0-unstable-2025-03-01' does not depend on '/nix/store/hv59bz9w4j154ajnhm4rckk5ccvqfkin-boxfort-0.1.4-dev'
```
