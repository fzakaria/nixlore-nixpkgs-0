From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: 0-unstable-2024-02-02 -> 0-unstable-2024-12-15
Date: Tue, 11 Aug 2026 12:43:33 +0000
Message-ID: <549380.c5253325933@nixpkgs.nixlore.dev>
In-Reply-To: <549380@nixpkgs.nixlore.dev>
References: <549380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549380#issuecomment-5253325933
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Modifying rec to finalAttrs in the script, as well as wrapProgram to runHook
> > 
> > 
> > there seems to be no hook that wraps the executable to have bash and wget in it's path though. after building the package, i just get the original script with the shebang patched at most.
> 
> So you want the original wrapper like before this modification instead of runHook, right? 🤔

Yes, but only because with the current state of the PR, it's *not wrapping* the script. I'm not aware of any better method to do wrap the script. And it needs to be wrapped to have bash and wget in it's path. Well, the other solution would be to replace all uses of bash and wget with their full executable path.

I'm not sure what runHook is doing here. If it's not interfering with the rest of the package definition you can also leave runHook there.
