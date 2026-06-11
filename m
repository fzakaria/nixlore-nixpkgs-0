From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.manuel: migrate to pyproject, enable __structuredAttrs, use finalAttrs, add changelog, enable tests
Date: Thu, 11 Jun 2026 11:30:09 +0000
Message-ID: <530486.c4680058893@nixpkgs.nixlore.dev>
In-Reply-To: <530486@nixpkgs.nixlore.dev>
References: <530486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530486#issuecomment-4680058893
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated the failing builds on aarch64_darwin, 5 are already failing:
- `calendar-cli`: already failing https://hydra.nixos.org/build/331503489
- `python313Packages.caldav`: https://hydra.nixos.org/build/331504163
- `python314Packages.caldav`: https://hydra.nixos.org/build/331504400
- `python313Packages.caldav_2`: https://hydra.nixos.org/build/331504158
- `sbomnix`: https://hydra.nixos.org/build/331456517

For the rest:
- `python313Packages.zconfig`, `python314Packages.zconfig`: caused by a call to `socket.getaddrinfo` failing in the sandbox, [works fine](https://github.com/Ambossmann/nixpkgs-review-gha/actions/runs/27342402592) with sandbox disabled
- `python31{3,4}Packages.zodb`: depends on `python31{3,4}Packages.zconfig`
- `vulnix`: depends on `python313Packages.zodb`
