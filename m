From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Mon, 18 Aug 2025 17:59:01 +0000
Message-ID: <433057.c3197894261@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3197894261
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we could just throw all builtins that we currently use in Nixpkgs in there for good measure

I don't think we need to make this PR more controversial by doing that now, but it does sound like a good future step.

Being explicit about the required builtins doesn't help with required language features, but it is still a good direction to head in. I agree it makes the intent of minfeatures clearer.

I wonder if it would be possible to have CI that evaluates nixpkgs with an overridden/replaced/shadowed `builtins`, to enforce we only use builtins that are explicitly listed in minfeatures? Or maybe this could be done more easily via nixpkgs-vet?
