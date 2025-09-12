From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Fri, 12 Sep 2025 19:35:11 +0000
Message-ID: <441204.c3286591451@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3286591451
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Set these packages to `null` without aliases.
> 
> * Add a `throw` alias for them, when these are enabled. The message would tell the user that this package first needs to be included, before they can use it.
> 
> * Add a script to automatically unexclude packages when they were updated.

I did 1 and 2 now. I'm not sure whether the "unexclude" approach would work - because we also excluded packages that are currently transitively broken. That means they might start working again when their broken dependency is updated. But we won't see that fact via the "package was updated on hackage".

Thus, I'll go for the conservative approach here for now: Keep it at 5 years and see where that leads us in practice. It's already huge savings.
