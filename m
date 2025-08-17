From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Sun, 17 Aug 2025 19:31:12 +0000
Message-ID: <432957.c3194604262@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#issuecomment-3194604262
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Taking a look. Is there a version of these that doesn't rebuild everything?
> 
> It might be doable by excluding some arguments, but excluding `paths` from the passing arguments makes it impossible to get its final state from `finalAttrs` and contradicts the purpose of this PR.

It came to me that we must not pass `paths` directly, as the chosen outputs does not necessarily contain the first output (whose `outPath` will be the string-interpolation result). Now `paths` is passed as `passthru.paths`.

I also found that some packages doesn't handle `passthru` careful enough when overriding, causing its attributes to be wiped out. Let's fall back to the original `paths` for now, and add a warning for this in subsequent PRs to prevent backward incompatibility.

As `extraOutputsToInstall` and `includeClosures` is still passed directly, this is still a staging PR. Should we pass them via `passthru` as well?
