From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Fri, 12 Jun 2026 17:55:58 +0000
Message-ID: <526068.c4693896644@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#issuecomment-4693896644
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized: we only have `listOf` and `nonEmptyListOf` allowed in `settings.type` so is this even necessary?

```
# Only emit an empty list if the original entry was also an empty list.
# This is so that values like k = [{ ... }] will not produce an output
# here, but k = [] will, even though they result in the same
# primitives = [].
optional (!hasOnlySections && v != null) (
  toOption indent n (concatMapStringsSep " " formatPrimitive primitives)
);
```

are we ever going to have an empty list as 'original entry' here?
