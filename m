From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modular services: porting legacy modules consisting of multiple services
Date: Thu, 23 Jul 2026 21:16:57 +0000
Message-ID: <490688.c5063527082@nixpkgs.nixlore.dev>
In-Reply-To: <490688@nixpkgs.nixlore.dev>
References: <490688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490688#issuecomment-5063527082
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(earlier i posted this [on matrix](https://matrix.to/#/!skjfPnBZwrJbAxHTxh:nixos.org/$0w5HDDoI65--l-hKWHOnOLY10sHo4dyIwoDC-W0zytU?via=nixos.org&via=matrix.org&via=nixos.dev):)

i might have mentioned i considered modular services' child services feature something i had mixed feelings on, figuring that at face value i considered it closer to nixos services' way of doing things than to keeping distributing services across nodes a first-class citizen the way i'd like. i now managed to do a PoC on defining services on the nixpkgs side in a somewhat more logistics-agnostics way, such that the consumer could kind of rearrange things the way they prefer. i'll admit this builds upon contracts (this wasn't a 1-commit branch), but at least i now maybe got something tangible to show for how i generally felt on direction there, i guess.
https://github.com/KiaraGrouwstra/nixpkgs/commit/c01bd0145f8bb829ea4875b1ca3a40b99e1b1371

i considered having the rearrangements generated as well, but module system wanted separate evals to like prevent some infinite recursions. so maybe room for improvement still, but contracts-wise, the idea would be to have services client-style indicate what they'd want from lower-level services they'd consume. for the sake of simplicity, this example sorta cheated there by pretending the whole db config (i.e. also 'server side') is wholesale configured as part of that as well (on top of.. not being a real db).
but yeah, i hope the idea sorta came across.
