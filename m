From: "riz0id" <riz0id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `-fobject-determinism` is enabled by default in the generic Haskell package builder
Date: Wed, 13 May 2026 12:40:29 +0000
Message-ID: <517443.c4441062808@nixpkgs.nixlore.dev>
In-Reply-To: <517443@nixpkgs.nixlore.dev>
References: <517443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517443#issuecomment-4441062808
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can pass enableObjectDeterminism = false; yourself if necessary. In general, we are our own packaging effort with our own priorities. Since reproducible builds are a major goal, we enable this flag even though it has some drawbacks (like longer compilation times).

I dislike this argument because I could just as well say the "well, but sure, however you can set `enableObjectDeterminism = true`"? However, if `enableObjectDeterminism = true` then that affects everyone who isn't expecting the flag to be enabled, because its experimental and disabled by default. For all the people who absolutely need deterministic builds all the way down to .so files, then I would imagine they're explicitly settings `-fobject-determinism` explicitly themselves since its not on by default after all...

Also, just to be clear. The determinism that is being added has to do with:

- Determinism of unique names in IR which would only be exposed through compiler dumps.
- `addDependentFile` order which isn't relevant to Nix.
- Determinism of rewrite rule applications
- Interface files determinism

Are these typically things that fall under the priority of reproducible builds for other compilers? If not, then why is it being prioritized in this case despite the flag being experimental? 

Give me time to get a minimal reproduction of the GHC panic.
