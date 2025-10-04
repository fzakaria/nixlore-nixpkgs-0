From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sat, 04 Oct 2025 03:38:38 +0000
Message-ID: <444721.c3367849386@nixpkgs.nixlore.dev>
In-Reply-To: <444721@nixpkgs.nixlore.dev>
References: <444721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444721#issuecomment-3367849386
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #428932 provides some `openjpeg` packaging fixes that
1. Directs CMake files installation to the `dev` output instead of the `out` output, and
2. Increase `<pkg>.overrideAttrs` overridability by adopting `stdenv.mkDerivation`'s fixed-point attribute support.

As the relocation of CMake files causes the change of `drvPath` triggers the mass rebuild, this PR targets the `staging` branch. The misplaced CMake files are not failing the dependent packages and doesn't seem like a blocker. Still, I hope to merge it before the branch-off due to the difficulty to backport staging changes.

It's also okay to split the overriding improvement into another (non-staging) PR if it helps speed up the review process.

Cc: @codyopel
