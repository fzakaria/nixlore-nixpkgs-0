From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.11] llvmPackages_22: init at 22.1.2
Date: Thu, 23 Apr 2026 22:13:14 +0000
Message-ID: <510867.c4308623243@nixpkgs.nixlore.dev>
In-Reply-To: <510867@nixpkgs.nixlore.dev>
References: <510867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510867#issuecomment-4308623243
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sometimes it is. The new `strictDeps` and `__structuredAttrs` checks, along with the not-so-new "new-package-not-in-`by-name`" check, are all *normally* safe to override. The problem is the word "normally": it can still break CI of PRs that include the offending commits (e.g. staging-next and haskell-updates), requiring *them* to override CI too.

If these aren't feasible to fix, it's normally fine to merge. But if they can be fixed in the current PR, they should be. (And even if it isn't feasible to fix *now*, or on the current PR's branch, if it can be fixed in a separate PR (maybe on another branch, or maybe later), it should be, because you're probably going to add new variants/packaged versions in the future too.)
