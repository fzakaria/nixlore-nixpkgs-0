From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config: make `allowBroken` actully allow everything marked as broken
Date: Wed, 24 Jun 2026 10:57:43 +0000
Message-ID: <534854.r4561494117@nixpkgs.nixlore.dev>
In-Reply-To: <534854@nixpkgs.nixlore.dev>
References: <534854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534854#pullrequestreview-4561494117
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Would be great to add more context to this, but I was able to figure it out:

Currently `broken = true` only causes `problems.broken` to be generated when `allowBroken = false`. So if `allowBroken = true`, no `problems.broken` exists, and so no error is thrown. But if somebody sets `problems.broken` directly, there's nothing that prevents it from throwing an error with `allowBroken = true`.

While this fixes the immediate problem, it's not entirely right, because there's also `NIXPKGS_ALLOW_BROKEN` and `allowBrokenPredicate`. Instead the right fix I believe is to move the entire `allowBroken` logic from the automated `problems.broken` to the `mkIf` conditional.
