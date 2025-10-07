From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: make name optional
Date: Tue, 07 Oct 2025 20:03:35 +0000
Message-ID: <447526.r3311695135@nixpkgs.nixlore.dev>
In-Reply-To: <447526@nixpkgs.nixlore.dev>
References: <447526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447526#pullrequestreview-3311695135
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If either `pname` or `version` is unspecified and `name` is unspecified, it results in the an error message `error: cannot coerce null to a string: null`, which is quite confusing and not informative.

The way many build helper handle this issue is to add assertions and if-else/optionalAttrs, but that would be inefficient wheel-reinvention. I would argue that passing `name`, `pname`, and `version` down directly to `stdenvNoCC.mkDerivation` would be a more elegant solution, and that's what I did in PR #432957.

Still, we could improve the error message while keeping this diff minimal with an extra `lib.throwIf`.
