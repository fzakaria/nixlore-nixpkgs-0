From: "vitto4" <vitto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Tue, 21 Jul 2026 12:37:28 +0000
Message-ID: <544112.c5034083680@nixpkgs.nixlore.dev>
In-Reply-To: <544112@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#issuecomment-5034083680
X-GitHub-Login: vitto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I wasn't sure about that either...
There are two versions available from nixpkgs currently :
- `prisma-engines_6`, version `6.19.3`
- `prisma-engines_7`, version `7.8.0`

As per the `package.json`, scholarsome needs `"prisma": "^4.15.0"`,  which would mean downgrading / creating a new package for `prisma-engines_4` ; probably not a good thing.

So there are two options I can think of :
1. Try and use `prisma-engines_6` anyway, if I'm lucky it's a drop-in replacement and it just works.
   The codebase may need to be patched here and there to get this to work though
   Also, as far as I can tell, it is only used in 3 packages at the moment, so it may go away eventually ?
3. Bundle a prisma-engines build pinned to version `4.15.0`, which is what I ended up doing.
   Seems easier to maintain, but as you said, it is perhaps less desirable.

Do you think option 1 would be better ? I could give it a go if you think it's worth trying
