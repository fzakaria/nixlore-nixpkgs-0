From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Wed, 04 Feb 2026 22:26:33 +0000
Message-ID: <464258.c3850057540@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-3850057540
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @shymega , I was about to add a review, then I discovered that the [`homepage`](https://www.rollo.com/driver-linux/) also provides a "Souce tarball". I think nixpkgs tries to build from source whenever possible. Is it possible to compile the driver from that source tarball? That would also increase the probability that it can be used on other architectures.

Building from source didn't work. See my mention in the PR description. The issue was that despite setting the right variables, the source tarball still attempted to install into the Nix store, under the CUPS directory. I didn't want to make this more complex by patching, so went with the binary.
