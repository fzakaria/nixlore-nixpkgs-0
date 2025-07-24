From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 15:49:08 +0000
Message-ID: <428076.c3113984770@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3113984770
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lix probably cannot be relied upon long term to never ever invent new language features that are on by default, but in general our position is "we're not doing that until there's a versioning mechanism and if CppNix forces our hand by not having a stability policy and adding features that are relied upon then we will take it case by case".

Currently one known feature Lix doesn't have is builtins.warn (but we will add it, and adding builtins is.. mostly considered acceptable assuming they have a fully defined contract). In general the attitude is "you don't add something that cannot be detected at runtime. if you don't like that then build a feature detection mechanism". See the Lix builtins.features issue on said feature detection mechanism. 

The other thing that Lix does is ban bad features that are sufficiently unused (thanks @piegamesde for pushing on this evolution!). The most notable ones so far are: 
- integer overflow (just gone. there's no replacement) 
- url literals (opt-out hard error)
- legacy let {} syntax (opt-out hard error) 

Those bans aren't a problem for nixpkgs because it just forces nixpkgs to stay honest with actually never adding them back.
