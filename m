From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: add normaliseNixPaths override
Date: Sat, 17 Oct 2026 14:16:06 +0000
Message-ID: <575237.r5558184152@nixpkgs.nixlore.dev>
In-Reply-To: <575237@nixpkgs.nixlore.dev>
References: <575237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575237#pullrequestreview-5558184152
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we should include this. This introduces dead code, which is hard to maintain and can very easily break in the future. Enabling it by default would also be an opinionated choice, and I don't see any real benefit in doing so other than personal preference. Users who wish to use this patch can very easily use an overlay and `btop.overrideAttrs (oldAttrs: { patches = oldAttrs.patches ++ [ ... ]; })`.
