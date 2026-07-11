From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lagrange: Set meta.mainProgram
Date: Sat, 11 Jul 2026 18:01:15 +0000
Message-ID: <540748.c4948200526@nixpkgs.nixlore.dev>
In-Reply-To: <540748@nixpkgs.nixlore.dev>
References: <540748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540748#issuecomment-4948200526
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we should probably try to get the `meta.mainProgram` property set on all derivations that only have one program, since the evaluation warning:
```
warning: getExe: Package "lagrange-1.20.9" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".
```

Seems to indicate this fallback should not be preferred.
