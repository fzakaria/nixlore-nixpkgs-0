From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.bson: 0.5.10 -> 0.5.10-unstable-2025-11-27, fix build
Date: Sat, 03 Jan 2026 10:34:34 +0000
Message-ID: <476538.c3706961664@nixpkgs.nixlore.dev>
In-Reply-To: <476538@nixpkgs.nixlore.dev>
References: <476538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476538#issuecomment-3706961664
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the build failure of `python314Packages.django-q2` was probably not relevant to `bson`'s update, as its counterpart `python313Packages.django-q2` was built successfully. Instead, it might be caused by some changes introduced by Python 3.14, though it was not discovered until I managed to fix the build failure of `bson`, since `django-q2` depends on `bson`.

As for why I didn't run `nixpkgs-review-gha` for darwin platforms, the CI stuck at the check phase of `python314Packages.django-q2`, complaining about `python3.14-django-q2> Could not connect to Valkey at /nix/build/nix-19096-376180273/run/redis.sock: No such file or directory`. I didn't know why this happened. Logs can be found here: <https://github.com/StarryReverie/nixpkgs-review-gha/actions/runs/20675527979/job/59363251864>.
