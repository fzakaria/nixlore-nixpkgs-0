From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcpdump: init at 0.36.0
Date: Mon, 27 Oct 2025 14:00:18 +0000
Message-ID: <454547.c3451440672@nixpkgs.nixlore.dev>
In-Reply-To: <454547@nixpkgs.nixlore.dev>
References: <454547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454547#issuecomment-3451440672
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be fair, this derivation is much more comprehensive than mine (#437003). I skipped both static linking and the third-party eBPF tests. I started out trying to do what this derivation does but gave up because it was getting complicated and I'm not a Go programmer. I felt it was better to keep it as simple as possible to enable it to be maintained by anyone in the Nix community.

I don't think there's any need for a static binary within the nix ecosystem. Static binaries and nix are different approaches to providing stability. If a static binary is needed, it's better just to download a release from the author's GitHub repo.

Regarding the tests, I think it's OK to assume that these have been run in the author's CI and that building with nix won't have changed the behaviour. However, I haven't tested the output of my derivation at all thoroughly, and I'd be glad if you could try it out @dvaerum since you have real use cases for it.
