From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lib.systems: performance improvements
Date: Mon, 15 Jun 2026 14:13:57 +0000
Message-ID: <520174.r4498178104@nixpkgs.nixlore.dev>
In-Reply-To: <520174@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174#pullrequestreview-4498178104
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I looked through this carefully and I couldn't find any regressions. I ran a lot of AI-assisted examples through the new code and the old, and the only differences in behavior are documented in this PR (`_type`, functions in the attrsets).

Minor notes that I don't expect any action on:

- I see some fragility in the `inspect.nix` `matchPattern`/copied `matchAttrs`. These drop the `isAttrs` guards on the assumption that "input data will always share a structure." Every current entry in patterns has attrset-valued top-level keys, so it holds. But a future pattern with a scalar top-level value (like the `isStatic = true` style already used in the separate `platformPatterns`!) would make `attrNames` throw on a mismatch rather than return false. Maybe a one-line comment near patterns warning "top-level values must be attrsets" would protect this. I'm OK with the status quo though.
- There are misleading local names in `parse.nix`: `appleComponents (["redox" "mmixware" "ghcjs" "mingw32" "uefi"])` isn't Apple-specific, and `hasBsdPrefix = hasPrefix "netbsd"` only matches `netbsd`. Both preserve the original behavior exactly; the names are just ... confusing.
- Public-ish rename: `lib.systems.inspect.matchAnyAttrs` -> `matchAnyPattern`. No in-tree references remain, and it isn't documented, so impact is negligible. I did a quick GitHub code search and didn't find anything.

I think we ought to check this in.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
