From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sameboy: 1.0.2 -> 1.0.5, modernize, add darwin support
Date: Wed, 11 Nov 2026 20:11:54 +0000
Message-ID: <577087.r5864814810@nixpkgs.nixlore.dev>
In-Reply-To: <577087@nixpkgs.nixlore.dev>
References: <577087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577087#pullrequestreview-5864814810
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested this on darwin and can confirm it works. That said, the current approach feels a bit clunky since the macOS SDL frontend is fairly limited. It only runs from the terminal without a proper .app bundle, and the hook to include one would require additional manual changes to the installPhase.

Honestly, I'm not sure why a user would choose this over the upstream native frontend. We actually could compile the native frontend using the Nixpkgs ibtool, but that requires fixes that need to be upstreamed to the ibtool port first.

Still, this is a working immediate solution. Unless someone else has objections or a quicker fix, LGTM. I plan to tackle the ibtool fixes later so we can get the native build fully working, but that's a longer-term project.

Reviewed-by: iedame <iedame@users.noreply.github.com>
