From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 12 Aug 2025 11:42:35 +0000
Message-ID: <427944.c3178964548@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3178964548
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For testing these type of changes, I usually branch off from nixos-unstable then cherry pick the commits there.

The commits in this branch are actually on top of a recent nixos-unstable rev, no churn between staging and unstable in the rocm dir to cause conflicts yet, so most ways of using this branch won't have to rebuild random staging things. `nixpkgs-review` will since it uses the post-merge state.

Sadly the horrible rebuild time is in directly changed packages and unavoidable :c

`hipblaslt` and the split `composable_kernel` parts are the worst offenders if anyone is interested in trying to improve them.
