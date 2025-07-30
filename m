From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Wed, 30 Jul 2025 14:22:08 +0000
Message-ID: <428733.c3136586876@nixpkgs.nixlore.dev>
In-Reply-To: <428733@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#issuecomment-3136586876
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python313Packages.mcp` fails with:
> 
> ```
> Executing pytestCheckPhase
> Disabled tests path glob "tests/server/test_sse_security.py" does not match any paths. Aborting
> ```

I'm having trouble reproducing this error.
I'm using the following command to try and get the same error:

```console
$ nix build --no-link -L .#.legacyPackages.x86_64-linux.python313Packages.mcp
```

Both with and without `--rebuild` it seems to go through successfully.
Also tried on different systems, but that didn't seem to change anything.
