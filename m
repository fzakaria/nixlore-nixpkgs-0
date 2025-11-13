From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Thu, 13 Nov 2025 15:02:23 +0000
Message-ID: <459416.c3528218590@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#issuecomment-3528218590
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To future readers:** Connor notified us on `#cuda:nixos.org` matrix that he's unlikely to be available any time soon, due to dealing with the grimmer aspects of life.

> All I can think of is the error I (sometimes) get when loading the stub library

Yeah we just need to rewrite the message 😂 Well, to ask for permission to rewrite the message

> But that’s a very heavy lift, which is why I looked into hook re-ordering. That’s the origin of my arrayUtilities PRs [...] While I agree hooks should have these properties, there’s so much in the way of a clean, principled implementation.

I know, I've been there: https://github.com/NixOS/nixpkgs/pull/297590/files#diff-ec85191a2f968fa96c76a95ed2755151e530eebeb9852acb6a96e07e6eee9f81R10-R36

> Can we just remove the stub entries for now and make an issue to fix everything else later?

If we do, I'd probably go with modifying `mkDerivation` with `disallowReferences` and `removeReferencesTo`. I guess let's ponder next time we chat @GaetanLepage ?
