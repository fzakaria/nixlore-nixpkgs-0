From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: use `-fmacro-prefix-map` to scrub `__FILE__` references
Date: Thu, 31 Jul 2025 18:40:19 +0000
Message-ID: <429880.c3140981876@nixpkgs.nixlore.dev>
In-Reply-To: <429880@nixpkgs.nixlore.dev>
References: <429880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429880#issuecomment-3140981876
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that shouldn’t be a blocker, as `sanitiseHeaderPathsHook`, `removeReferencesTo`, `nukeReferences`, and the current GCC patch all have a non-invertible mapping; avoiding throwing away information would require punctuation noise or Unicode or something.

If we can come up with a good invertible mapping then porting all of the reference‐removing helpers to use it may be a good idea in general, but for `__FILE__` I don’t quite see the use case? This shouldn’t affect debugging information, so if you’re loading the program in a debugger it should have all the correct source paths, and if you have the `.drv` then you know the entire dependency tree. On most distributions this would be printing a `/usr/include/…` path, so the UX seems no worse here. The only case I can really imagine is distinguishing between errors printed by two header variants in different derivations with the same name and version, in the absence of debug information, but header guards would break any such program anyway. And we already throw away information when the `__FILE__` reference is inside the build directory, as it will resolve to a relative path or `/build/…` or similar.
