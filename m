From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: Use tinygo + wasm & zip shrinking to reduce output size
Date: Mon, 08 Jun 2026 20:10:02 +0000
Message-ID: <529095.c4653041931@nixpkgs.nixlore.dev>
In-Reply-To: <529095@nixpkgs.nixlore.dev>
References: <529095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529095#issuecomment-4653041931
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Navidrome aims for tinygo, and thus the best support is to use that recomendation.

After talking with the navidrome maintainers in their discord the concensus was that

1. tinygo was originally chosen as the plugin infra was only going to support it, however a refactor made that a non-goal.
2. tinygo is not required and std go is fine
3. The primary benefit is smaller executable size at a cost of increased build time/cpu usage to compile the executable. Minor gains in memory may be found due to the executable being smaller.
4. One caveat is that tinygo is known problematic with GC. Lifecycle of plugins are short so this may not be an issue, one plugin maintainer mentioned they disable GC in their tinygo built plugins altogether. I wouldn't be comfortable with doing this for any go plugin, it would need to be opt in.

We've come back to my original concern of: why are we introducing a new build setup to save ~1MiB? This seems to be the only tangible benefit but I'm not sure why that is important here.

> I took inspiration from a different nixpkgs that uses tinygo and it used the same procedure as here.

Could you link that package? I didn't see it but I know that github search is pretty bad.
