From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: use only the system CA store
Date: Sun, 25 Oct 2026 09:47:18 +0000
Message-ID: <576558.c6396123701@nixpkgs.nixlore.dev>
In-Reply-To: <576558@nixpkgs.nixlore.dev>
References: <576558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576558#issuecomment-6396123701
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a little iffy on doing this. 
> I understand the motivation, and that we (in nixpkgs) primarily package uv for usage on nixos, but fact is that many people simple consume this package from a dev shell.
> Are we sure that we want to change the default behaviour of THE package manager for Python for all systems, without so much as a changelog note?

I think unvendoring the root CA certs is still important for future security issues to ensure that we can respond quickly without needing to patch all individual packages.

I'm not so sure now after reading all the comments here how you all feel about this?

To me, using the system trust store seems preferable over a built-in one, since any distro is probably going to be faster at updating their central trust store then we would be at patching uv.
