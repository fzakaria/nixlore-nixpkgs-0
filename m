From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.nixos: pass through `lib`
Date: Fri, 06 Mar 2026 20:27:16 +0000
Message-ID: <457506.c4013960966@nixpkgs.nixlore.dev>
In-Reply-To: <457506@nixpkgs.nixlore.dev>
References: <457506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457506#issuecomment-4013960966
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe both making `lib` extensible and supporting modifications elsewhere was a mistake.
It is bad dependency injection: largely implicit, but still requiring some irregular manual wiring and susceptible to version conflicts.
Reducing the irregular manual wiring will not lead to it being anywhere near good, just making itself more tempting, luring users deeper into this trap.

Consider the alternative: explicit parameters, attributes, etc. It's plain to see what goes where, and you can easily pull something out to make it reusable, just by looking at the individual parameters.

IMO we should either
1. use `importApply` to bundle dependencies into the *module* that needs it, not the *configuration* where that module happens to be used.
2. if that's somehow not easy enough, maybe use `specialArgs`. That still has potential for unnecessary conflict, but fewer than in `lib`.
