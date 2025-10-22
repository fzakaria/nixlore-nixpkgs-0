From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Wed, 22 Oct 2025 14:58:58 +0000
Message-ID: <454333.c3432819922@nixpkgs.nixlore.dev>
In-Reply-To: <454333@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#issuecomment-3432819922
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still a bit uneasy about doing this without a plan for handling Cargo/NPM/etc libraries. I'd like to hear from other people who do think this is good to go (e.g. @arianvp) what they imagine the path to having complete pURL information to look like.

For my 2ct, I think being able to start recording/getting some pURL information is already helpful, even if it doesn't include cargo/npm/etc dependencies yet. For the use case of matching installed software to security advisories, the data quality on both sides is terrible, and being able to (more easily) also include pURL in the heuristics to relate those seems sensible. To go down the rabbithole a bit further: the fact that an advisory exists for a dependency doesn't necessarily mean the depending package uses that library in a vulnerable way: except for a few high-profile exceptions, I'd say more often than not, the deeper in the dependency tree the dependency with the advisory exists, the _less_ likely it is that the system is actually affected by it in practice. For that reason, having better matching only at the 'shallow' side (while not yet having a solution for the 'deep' end) would be a good start. If formats like [VEX](https://openssf.org/blog/2023/09/07/vdr-vex-openvex-and-csaf/) gain traction, you could even imagine using the identifiers on the 'shallow' side to query for a VEX, for example in something like a [TEA](https://tc54.org/tea/) repo, and discover any relevant 'deeper' vulnerabilities via that route.

I agree it's all still rather speculative. I wish we had a way to mark structures as 'experimental', to make it easier to merge while signaling that we reserve the right to change things later.
