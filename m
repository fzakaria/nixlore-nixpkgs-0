From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: migrate nixosTests to systemd-nspawn where appropriate
Date: Sun, 23 Aug 2026 21:30:01 +0000
Message-ID: <555640.c5388565623@nixpkgs.nixlore.dev>
In-Reply-To: <555640@nixpkgs.nixlore.dev>
References: <555640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555640#issuecomment-5388565623
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like, I don't mean to be rude, I've just had a fair share of arguing about this nspawn stuff with people and I think it is a really rushed feature and the people running to migrate things over are a bit naive or often misinformed because of how this feature was marketed. 

I don't think people put enough thought into the implications of migrating the NixOS test driver into a less strict implementation, especially given it requires setting 4 different Nix daemon settings that are poorly documented, which I assume most nixpkgs contributors do not have set(up).

I am worried about the nixpkgs becoming more reliant on experiments like that, the more reliant we become the less easy it is to change the behavior once/if we find out there is a better way to do this. I don't want to end up in the same situation like with flakes where you have everyone using experimental feature, and now because of that, you have to worry about breaking changes, even tho it is experimental and it is the whole point, to be able to break things.

I think this nspawn should be more drop-in, and one can just `nix-build -A nixosTests.alloy.qemu` or `nix-build -A nixosTests.alloy.nspawn`, or we would have smarter scheduling for hydra/ofborg.
