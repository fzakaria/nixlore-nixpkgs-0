From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Wed, 01 Jul 2026 09:55:12 +0000
Message-ID: <506089.c4853016989@nixpkgs.nixlore.dev>
In-Reply-To: <506089@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#issuecomment-4853016989
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NyCodeGHG Switching Discord to an FHS env is something I’m interested in, but I think there is one big hurdle...

`buildFHSEnv` is only on Linux...

That would make Darwin, a bit of a 2nd class citizen for Discord (or the other way around if FHS turns out worse), and it would also add more maintenance burden. We would need to keep a Linux FHS implementation and the current Darwin implementation anyway, since Darwin cannot use the same approach

Correct me if I’m wrong, but `buildFHSEnv` is mostly meant as an escape hatch for truly unavoidable situations, like Steam, self-updating binaries, or software that is hard/unfeasible to patch for Nix(OS). I’m not sure we should force Discord into that _just_ for Krisp, especially when we can support Krisp just fine without it
