From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Sat, 29 Aug 2026 10:01:39 +0000
Message-ID: <552774.r5057579836@nixpkgs.nixlore.dev>
In-Reply-To: <552774@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#pullrequestreview-5057579836
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think we should do this.

There's one major issue though: virtiofsd doesn't support Darwin. IMO Darwin is an inferior platform these days and I wouldn't want to sacrifice major speedups for support of that platform. These speedups are not only an improvement to dev experience, but also valuable to NixOS infra (cc @nixos/infra) in terms of speeding up builds.

At the same time, we do explicitly support Darwin currently and I can't just make that call on my own in good faith.

So the question goes to the rest of @NixOS/test-driver: what do you think?

Proposals I see moving forward:

* Keep 9pfs for darwin (and accept the risk of regular breakage because the codepath isn't tested by default)
* Drop Darwin entirely and ask people to work with VM builders instead. I've heard there are decent solutions these days, e.g. https://github.com/applicative-systems/vzvm which explicitly mentions that it has nested virtualisation!

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
