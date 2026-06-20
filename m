From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lib.systems: performance improvements
Date: Sat, 20 Jun 2026 21:05:49 +0000
Message-ID: <520174.c4759986760@nixpkgs.nixlore.dev>
In-Reply-To: <520174@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174#issuecomment-4759986760
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see some fragility in the inspect.nix matchPattern/copied matchAttrs. These drop the isAttrs guards on the assumption that "input data will always share a structure." Every current entry in patterns has attrset-valued top-level keys, so it holds. But a future pattern with a scalar top-level value (like the isStatic = true style already used in the separate platformPatterns!) would make attrNames throw on a mismatch rather than return false. Maybe a one-line comment near patterns warning "top-level values must be attrsets" would protect this. I'm OK with the status quo though.

Added this comment:
```nix
	# Note: All toplevel attributes within a pattern are expected to be attrsets.
	# matchAttrsUnchecked should be changed if a pattern is ever added that
	# doesn't follow this axiom
```
Second note wasn't changed in this PR, and I think third note is fine.

> Do you want to address any of these before and/or after merge?

I think we're good to merge now.
